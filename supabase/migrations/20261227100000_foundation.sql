-- Schemas, privileges, enums and helpers everything else builds on.

create extension if not exists btree_gist with schema extensions;
create extension if not exists pg_trgm with schema extensions;
create extension if not exists pgcrypto with schema extensions;

-- Not listed in the API schemas, so nothing here is reachable by clients.
-- Row policies call a few of its functions, which is why USAGE is granted.
create schema private;
revoke all on schema private from public;
grant usage on schema private to anon, authenticated, service_role;

-- Nothing is reachable until a migration grants it by name.
alter default privileges in schema public
  revoke all on tables from anon, authenticated;
alter default privileges in schema public
  revoke all on sequences from anon, authenticated;
alter default privileges in schema public
  revoke all on functions from anon, authenticated;
alter default privileges revoke execute on functions from public;

create type public.booking_status as enum
  ('pending', 'confirmed', 'in_progress', 'completed', 'cancelled');
create type public.order_status as enum
  ('pending_confirmation', 'preparing', 'ready_for_pickup', 'out_for_delivery',
   'completed', 'rejected', 'cancelled');
create type public.fulfillment_method as enum ('delivery', 'pickup');
create type public.stock_reason as enum
  ('initial', 'restock', 'adjustment', 'order_confirmed', 'order_cancelled');
create type public.reward_status as enum ('available', 'redeemed', 'voided');
create type public.reset_status as enum
  ('pending', 'issued', 'used', 'expired', 'rejected');
create type public.push_status as enum
  ('queued', 'accepted', 'delivered', 'failed');
create type public.notification_type as enum
  ('booking', 'order', 'loyalty', 'offer');

-- Raises an error the apps can recognise: MESSAGE is a stable code, DETAIL is
-- optional JSON.
create function private.fail(p_code text, p_detail jsonb default null)
returns void language plpgsql set search_path = '' as $$
begin
  raise exception using
    errcode = 'P0001', message = p_code, detail = coalesce(p_detail::text, '');
end $$;

create function private.set_updated_at()
returns trigger language plpgsql set search_path = '' as $$
begin
  new.updated_at := now();
  return new;
end $$;

-- Same rule as normalizeIraqiPhone in packages/validators.
create function private.normalize_phone(p_input text)
returns text language sql immutable set search_path = '' as $$
  select '+964' || (regexp_match(
    regexp_replace(
      translate(p_input, '٠١٢٣٤٥٦٧٨٩۰۱۲۳۴۵۶۷۸۹', '01234567890123456789'),
      '[\s()\u200e\u200f\u202a-\u202e\u2066-\u2069-]', '', 'g'),
    '^(?:\+964|00964|964)?0?(7\d{9})$'))[1]
$$;

create function private.today()
returns date language sql stable set search_path = '' as $$
  select (now() at time zone 'Asia/Baghdad')::date
$$;

-- Idempotency -----------------------------------------------------------------

create table private.idempotency_keys (
  user_id uuid not null,
  request_id uuid not null,
  operation text not null,
  payload_hash text not null,
  response jsonb,
  created_at timestamptz not null default now(),
  primary key (user_id, request_id)
);
create index on private.idempotency_keys (created_at);

-- Claims a request id. Returns the stored response when the request already
-- ran, or null when the caller must do the work and then call finish_request.
-- A concurrent duplicate waits here until the first one commits.
create function private.begin_request(
  p_request_id uuid, p_operation text, p_payload jsonb
) returns jsonb language plpgsql set search_path = '' as $$
declare
  v_hash text := md5(p_payload::text);
  v_row private.idempotency_keys;
begin
  if p_request_id is null then perform private.fail('request_id_required'); end if;

  insert into private.idempotency_keys (user_id, request_id, operation, payload_hash)
  values (auth.uid(), p_request_id, p_operation, v_hash)
  on conflict do nothing;
  if found then return null; end if;

  select * into v_row from private.idempotency_keys
  where user_id = auth.uid() and request_id = p_request_id;
  if v_row.operation <> p_operation or v_row.payload_hash <> v_hash then
    perform private.fail('request_id_reused');
  end if;
  return v_row.response;
end $$;

create function private.finish_request(p_request_id uuid, p_response jsonb)
returns jsonb language plpgsql set search_path = '' as $$
begin
  update private.idempotency_keys set response = p_response
  where user_id = auth.uid() and request_id = p_request_id;
  return p_response;
end $$;

-- Rate limiting ---------------------------------------------------------------

create table private.rate_limits (
  key text primary key,
  window_start timestamptz not null,
  hits integer not null
);

-- Counts one attempt; false means the limit is exceeded. The caller must not
-- raise after a false result or a failed attempt, since that would roll the
-- count back.
create function private.allow_attempt(p_key text, p_max integer, p_window interval)
returns boolean language plpgsql set search_path = '' as $$
declare
  v_hits integer;
begin
  insert into private.rate_limits as r (key, window_start, hits)
  values (p_key, now(), 1)
  on conflict (key) do update set
    hits = case when r.window_start < now() - p_window then 1 else r.hits + 1 end,
    window_start =
      case when r.window_start < now() - p_window then now() else r.window_start end
  returning hits into v_hits;
  return v_hits <= p_max;
end $$;

-- One-time codes --------------------------------------------------------------

-- Ten characters without look-alikes, about 50 bits.
create function private.new_code()
returns text language sql volatile set search_path = '' as $$
  select string_agg(
    substr('ABCDEFGHJKMNPQRSTVWXYZ0123456789', (get_byte(b, i) & 31) + 1, 1), '')
  from (select extensions.gen_random_bytes(10) as b) r, generate_series(0, 9) i
$$;

create function private.hash_code(p_code text)
returns text language sql immutable set search_path = '' as $$
  select encode(extensions.digest(
    upper(regexp_replace(p_code, '[\s-]', '', 'g')), 'sha256'), 'hex')
$$;
