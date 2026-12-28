// Sets a new password with the one-time code the centre sent by WhatsApp.
// The code is checked, counted and used up by the database.

const url = Deno.env.get("SUPABASE_URL")!;
// The new secret key where the platform offers one, so that the legacy keys can
// be switched off. The local stack still has only the legacy one.
const key: string =
  JSON.parse(Deno.env.get("SUPABASE_SECRET_KEYS") || "{}").default ??
    Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;

const cors = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers":
    "authorization, x-client-info, apikey, content-type",
};

const reply = (status: number, body: Record<string, unknown>) =>
  Response.json(body, { status, headers: cors });

const asServer = (path: string, method: string, body: unknown) =>
  fetch(url + path, {
    method,
    headers: {
      apikey: key,
      Authorization: `Bearer ${key}`,
      "Content-Type": "application/json",
    },
    body: JSON.stringify(body),
  });

Deno.serve(async (request) => {
  if (request.method === "OPTIONS") return new Response(null, { headers: cors });
  if (request.method !== "POST") return reply(405, { error: "method_not_allowed" });

  const input = await request.json().catch(() => null);
  const { phone, code, password } = input ?? {};
  if (
    typeof phone !== "string" || phone.length > 30 ||
    typeof code !== "string" || code.length > 40 ||
    typeof password !== "string"
  ) {
    return reply(400, { error: "invalid_request" });
  }
  // Checked first, so that a refused password does not use the code up. 72
  // bytes is all bcrypt reads.
  if (password.length < 8 || new TextEncoder().encode(password).length > 72) {
    return reply(400, { error: "weak_password" });
  }

  const consumed = await asServer(
    "/rest/v1/rpc/consume_password_reset",
    "POST",
    { p_phone: phone, p_code: code },
  );
  if (!consumed.ok) {
    console.error("consume_password_reset failed", consumed.status);
    return reply(500, { error: "unexpected" });
  }
  const userId = await consumed.json();
  if (userId === null) return reply(400, { error: "invalid_code" });

  const updated = await asServer(`/auth/v1/admin/users/${userId}`, "PUT", {
    password,
  });
  if (!updated.ok) {
    console.error("password update failed", updated.status);
    return reply(500, { error: "unexpected" });
  }
  return reply(200, { ok: true });
});
