// Sends queued notifications to OneSignal and follows them until delivery.
//   POST /push         from the database: something is due
//   POST /push/events  from OneSignal's Event Streams: something happened
// Each caller proves itself with its own shared secret.

const env = (name: string) => Deno.env.get(name) || null;

const supabaseUrl = env("SUPABASE_URL")!;
// The new secret key where the platform offers one, so that the legacy keys can
// be switched off. The local stack still has only the legacy one.
const serverKey: string =
  JSON.parse(Deno.env.get("SUPABASE_SECRET_KEYS") || "{}").default ??
    Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const appId = env("ONESIGNAL_APP_ID");
const oneSignalKey = env("ONESIGNAL_REST_API_KEY");
// Replaced only by the tests.
const oneSignalUrl = env("ONESIGNAL_API_URL") ?? "https://api.onesignal.com";
// Where a click in a browser leads. Without it, clicks open the site's own URL
// as set in OneSignal.
const siteUrl = env("CUSTOMER_APP_URL")?.replace(/\/$/, "");
// The same for what staff are told, which opens the panel. Staff receive it on
// the devices where they are signed in to the customer app.
const panelUrl = env("ADMIN_APP_URL")?.replace(/\/$/, "") ?? siteUrl;

const batch = 50;
const reply = (status: number, body: unknown = {}) =>
  Response.json(body, { status });

async function hasSecret(request: Request, header: string, name: string) {
  const expected = env(name);
  const given = request.headers.get(header);
  if (!expected || !given) return false;
  // Hashed first, so that the time taken says nothing about the secret.
  const [a, b] = await Promise.all([expected, given].map(async (text) =>
    new Uint8Array(
      await crypto.subtle.digest("SHA-256", new TextEncoder().encode(text)),
    )
  ));
  return a.reduce((different, byte, i) => different | (byte ^ b[i]), 0) === 0;
}

async function rpc(name: string, args: Record<string, unknown>) {
  const response = await fetch(`${supabaseUrl}/rest/v1/rpc/${name}`, {
    method: "POST",
    headers: {
      apikey: serverKey,
      Authorization: `Bearer ${serverKey}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify(args),
  });
  if (!response.ok) throw new Error(`${name}: ${response.status}`);
  const text = await response.text();
  return text ? JSON.parse(text) : null;
}

const oneSignal = (path: string, init: RequestInit = {}) =>
  fetch(oneSignalUrl + path, {
    ...init,
    headers: {
      Authorization: `Key ${oneSignalKey}`,
      "Content-Type": "application/json",
    },
    signal: AbortSignal.timeout(15_000),
  });

type Push = {
  log_id: string;
  user_id: string;
  type: keyof typeof pages | keyof typeof panelPages;
  entity_id: string | null;
  title_ar: string;
  title_en: string;
  body_ar: string;
  body_en: string;
};

const pages = {
  booking: (id: string | null) => `/bookings/view/${id}`,
  order: (id: string | null) => `/account/orders/view/${id}`,
  loyalty: () => "/account/loyalty",
  offer: () => "/",
  reminder: () => "/",
  product: (id: string | null) => `/store/product/${id}`,
  test: () => "/account/notifications",
  message: () => "/account/notifications",
  extra: (id: string | null) => `/bookings/view/${id}`,
  product_comment: (id: string | null) => `/store/product/${id}`,
  service_comment: (id: string | null) => `/services/item/${id}`,
  referral: () => "/account/loyalty",
};
const panelPages = {
  staff_booking: (id: string | null) => `/bookings/view/${id}`,
  staff_order: (id: string | null) => `/orders/view/${id}`,
  staff_comment: () => "/customers/comments",
  staff_review: () => "/customers/reviews",
  staff_request: () => "/customers/password-requests",
  staff_security: () => "/settings/security",
};

function address(push: Push) {
  if (push.type in panelPages) {
    return panelUrl +
      panelPages[push.type as keyof typeof panelPages](push.entity_id);
  }
  return siteUrl + pages[push.type as keyof typeof pages](push.entity_id);
}

async function send(push: Push) {
  let id: string | null = null;
  let error: string | null = null;
  let retry = false;
  try {
    const response = await oneSignal("/notifications?c=push", {
      method: "POST",
      body: JSON.stringify({
        app_id: appId,
        // The same on every try: OneSignal sends it once.
        idempotency_key: push.log_id,
        target_channel: "push",
        include_aliases: { external_id: [push.user_id] },
        headings: { ar: push.title_ar, en: push.title_en },
        contents: { ar: push.body_ar, en: push.body_en },
        data: { type: push.type, entity_id: push.entity_id },
        // Wakes a sleeping phone. Offers can wait until it is next used.
        priority: push.type === "offer" || push.type === "message" ? 5 : 10,
        ...(siteUrl
          ? {
            web_url: address(push),
            chrome_web_icon: `${siteUrl}/icons/Icon-192.png`,
            chrome_web_badge: `${siteUrl}/icons/badge.png`,
          }
          : {}),
      }),
    });
    const body = await response.json().catch(() => null);
    if (response.ok && body?.id) {
      id = body.id;
    } else if (response.ok) {
      // Nobody to send to: notifications are off on every device.
      error = "not_subscribed";
    } else {
      retry = response.status === 429 || response.status >= 500;
      error = `http_${response.status}`;
      // Never the request, which holds the key.
      console.error("OneSignal refused", response.status, body?.errors);
    }
  } catch {
    retry = true;
    error = "unreachable";
  }
  await rpc("record_push", {
    p_log_id: push.log_id,
    p_onesignal_id: id,
    p_error: error,
    p_retry: retry,
  });
}

// OneSignal's names: `failed` counts unsubscribed devices and `errored` counts
// delivery errors. `received` needs a paid plan, so without it a push that
// reached Google, Apple or the browser's service stays "accepted".
async function check(id: string) {
  const response = await oneSignal(
    `/notifications/${encodeURIComponent(id)}?app_id=${appId}`,
  ).catch(() => null);
  // Asked again later.
  if (!response?.ok) return;
  const message = await response.json();
  if (message.received > 0) {
    await rpc("record_push_delivery", {
      p_onesignal_id: id,
      p_delivered: true,
      p_error: null,
    });
  } else if (
    !(message.successful > 0) && (message.errored > 0 || message.failed > 0)
  ) {
    await rpc("record_push_delivery", {
      p_onesignal_id: id,
      p_delivered: false,
      p_error: message.errored > 0 ? "delivery_error" : "not_subscribed",
    });
  }
}

async function work() {
  let sent = 0;
  // A few rounds at most; the next wake-up takes the rest.
  for (let round = 0; round < 10; round++) {
    const pushes: Push[] = await rpc("claim_pushes", { p_limit: batch });
    for (let i = 0; i < pushes.length; i += 10) {
      // One that cannot be recorded is offered again; the rest go on.
      const results = await Promise.allSettled(
        pushes.slice(i, i + 10).map(send),
      );
      for (const result of results) {
        if (result.status === "rejected") console.error(String(result.reason));
      }
    }
    sent += pushes.length;
    if (pushes.length < batch) break;
  }
  const accepted: string[] = await rpc("pushes_to_check", { p_limit: batch });
  await Promise.allSettled(accepted.map(check));
  return reply(200, { sent, checked: accepted.length });
}

async function event(request: Request) {
  const input = await request.json().catch(() => null);
  const { event_id, kind, message_id, reason } = input ?? {};
  if (
    typeof event_id !== "string" || !event_id || event_id.length > 200 ||
    typeof message_id !== "string" || !message_id || message_id.length > 200
  ) {
    return reply(400, { error: "invalid_request" });
  }
  const delivered = kind === "message.push.received";
  if (delivered || kind === "message.push.failed") {
    await rpc("record_push_event", {
      p_event_id: event_id,
      p_onesignal_id: message_id,
      p_delivered: delivered,
      p_error: typeof reason === "string" && reason ? reason : "delivery_error",
    });
  }
  return reply(200);
}

Deno.serve(async (request) => {
  if (request.method !== "POST") return reply(405);
  try {
    if (new URL(request.url).pathname.endsWith("/events")) {
      return await hasSecret(request, "x-webhook-secret", "ONESIGNAL_WEBHOOK_SECRET")
        ? await event(request)
        : reply(401);
    }
    if (!await hasSecret(request, "x-push-secret", "PUSH_SECRET")) return reply(401);
    if (!appId || !oneSignalKey) return reply(503, { error: "not_configured" });
    return await work();
  } catch (error) {
    console.error(error instanceof Error ? error.message : "unexpected");
    return reply(500, { error: "unexpected" });
  }
});
