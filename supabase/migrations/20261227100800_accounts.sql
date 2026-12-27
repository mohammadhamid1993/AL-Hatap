-- Walk-in customers, invitations, password help and account deletion.

create table public.invitations (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.profiles,
  token_hash text not null unique,
  expires_at timestamptz not null,
  used_at timestamptz,
  used_by uuid references public.profiles,
  revoked_at timestamptz,
  created_by uuid,
  created_at timestamptz not null default now()
);
create unique index one_open_invitation on public.invitations (profile_id)
  where used_at is null and revoked_at is null;
create index on public.invitations (used_by);

create table public.password_reset_requests (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users on delete cascade,
  phone text not null,
  status public.reset_status not null default 'pending',
  token_hash text,
  expires_at timestamptz,
  failed_attempts smallint not null default 0,
  handled_by uuid,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check ((status = 'issued') <= (token_hash is not null and expires_at is not null))
);
create unique index one_open_reset on public.password_reset_requests (user_id)
  where status in ('pending', 'issued');
create index on public.password_reset_requests (status, created_at desc);

-- Administrators --------------------------------------------------------------

-- Run by the project owner in the SQL editor; no API role can reach it. The
-- person signs up in the customer app first. Auth refuses to enrol a second
-- factor on an account without an email, which is why one is set here. It is
-- only a label: email sign-in stays disabled.
create function private.grant_admin(p_phone text, p_email text)
returns void language plpgsql set search_path = '' as $$
declare
  v_user uuid := (select user_id from public.profiles
    where phone = private.normalize_phone(p_phone) and user_id is not null);
begin
  if v_user is null then perform private.fail('not_found'); end if;
  if coalesce(p_email, '') !~ '^[^@\s]+@[^@\s]+$' then
    perform private.fail('invalid_email');
  end if;
  update auth.users set email = lower(p_email), email_confirmed_at = now()
  where id = v_user;
  insert into public.admin_users (user_id) values (v_user)
  on conflict (user_id) do update set is_active = true;
end $$;

-- Walk-in customers -----------------------------------------------------------

create function public.create_walk_in_customer(
  p_full_name text, p_phone text, p_allow_existing_account boolean default false
) returns uuid language plpgsql security definer set search_path = '' as $$
declare
  v_phone text := private.normalize_phone(p_phone);
  v_existing uuid;
  v_id uuid;
begin
  perform private.require_admin();
  if v_phone is null then perform private.fail('invalid_phone'); end if;
  if char_length(coalesce(btrim(p_full_name), '')) not between 2 and 80 then
    perform private.fail('invalid_name');
  end if;
  select id into v_existing from public.profiles
  where phone = v_phone and user_id is not null;
  if v_existing is not null and not coalesce(p_allow_existing_account, false) then
    perform private.fail('account_exists', jsonb_build_object('profile_id', v_existing));
  end if;

  insert into public.profiles (full_name, phone) values (btrim(p_full_name), v_phone)
  on conflict (phone)
    where user_id is null and merged_into is null and deleted_at is null
    do nothing
  returning id into v_id;
  if v_id is null then
    perform private.fail('customer_exists', jsonb_build_object('profile_id', (
      select id from public.profiles where phone = v_phone
        and user_id is null and merged_into is null and deleted_at is null)));
  end if;
  perform private.audit('create_walk_in_customer', 'profiles', v_id::text);
  return v_id;
end $$;

create function public.set_customer_blocked(p_profile_id uuid, p_blocked boolean)
returns void language plpgsql security definer set search_path = '' as $$
begin
  perform private.require_admin();
  update public.profiles set is_blocked = p_blocked where id = p_profile_id;
  if not found then perform private.fail('not_found'); end if;
  perform private.audit('set_customer_blocked', 'profiles', p_profile_id::text,
    null, jsonb_build_object('is_blocked', p_blocked));
end $$;

-- Invitations -----------------------------------------------------------------

-- Returns the code once; only its hash is kept. A new code replaces an old one.
create function public.create_invitation(p_profile_id uuid)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  v_profile public.profiles;
  v_code text := private.new_code();
  v_expires timestamptz := now() + interval '7 days';
begin
  perform private.require_admin();
  select * into v_profile from public.profiles where id = p_profile_id for update;
  if v_profile.id is null or v_profile.user_id is not null
    or v_profile.merged_into is not null or v_profile.deleted_at is not null
  then
    perform private.fail('not_a_walk_in_customer');
  end if;
  update public.invitations set revoked_at = now()
  where profile_id = p_profile_id and used_at is null and revoked_at is null;
  insert into public.invitations (profile_id, token_hash, expires_at, created_by)
  values (p_profile_id, private.hash_code(v_code), v_expires, auth.uid());
  perform private.audit('create_invitation', 'profiles', p_profile_id::text);
  return jsonb_build_object(
    'code', v_code, 'phone', v_profile.phone, 'expires_at', v_expires);
end $$;

-- Moves a walk-in customer's history into the caller's account. Expected
-- failures are returned, not raised, so that the attempt stays counted.
create function public.redeem_invitation(p_code text)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  v_customer public.profiles := private.require_customer();
  v_invitation public.invitations;
  v_from uuid;
begin
  if not private.allow_attempt('invitation:' || v_customer.id, 10, interval '1 hour')
  then
    return jsonb_build_object('ok', false, 'error', 'too_many_attempts');
  end if;
  select * into v_invitation from public.invitations
  where token_hash = private.hash_code(p_code)
    and used_at is null and revoked_at is null and expires_at > now()
  for update;
  if v_invitation.id is null then
    return jsonb_build_object('ok', false, 'error', 'invalid_code');
  end if;
  v_from := v_invitation.profile_id;

  -- In a fixed order, so two merges cannot deadlock.
  perform private.lock_loyalty(least(v_from, v_customer.id));
  perform private.lock_loyalty(greatest(v_from, v_customer.id));

  update public.vehicles set profile_id = v_customer.id where profile_id = v_from;
  update public.service_records set profile_id = v_customer.id where profile_id = v_from;
  update public.loyalty_rewards set profile_id = v_customer.id where profile_id = v_from;
  update public.loyalty_transactions set profile_id = v_customer.id
  where profile_id = v_from;
  perform private.settle_loyalty(v_from);
  perform private.settle_loyalty(v_customer.id);

  update public.profiles set merged_into = v_customer.id where id = v_from;
  update public.invitations set used_at = now(), used_by = v_customer.id
  where id = v_invitation.id;
  perform private.audit('redeem_invitation', 'profiles', v_from::text, null,
    jsonb_build_object('merged_into', v_customer.id));
  return jsonb_build_object('ok', true);
end $$;

-- Password help ---------------------------------------------------------------

-- Says nothing about whether the phone has an account.
create function public.request_password_reset(p_phone text)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_phone text := private.normalize_phone(p_phone);
  v_ip text := coalesce(nullif(current_setting('request.headers', true), '')::jsonb
    ->> 'cf-connecting-ip', 'unknown');
begin
  if v_phone is null then perform private.fail('invalid_phone'); end if;
  if not private.allow_attempt('reset-ip:' || v_ip, 30, interval '1 hour')
    or not private.allow_attempt('reset:' || v_phone, 3, interval '1 hour')
  then
    return;
  end if;
  update public.password_reset_requests set status = 'expired'
  where phone = v_phone and status = 'issued' and expires_at <= now();
  insert into public.password_reset_requests (user_id, phone)
  select user_id, phone from public.profiles
  where phone = v_phone and user_id is not null
    -- Administrators recover access through the Supabase dashboard.
    and not exists (select 1 from public.admin_users a where a.user_id = profiles.user_id)
  on conflict (user_id) where status in ('pending', 'issued') do nothing;
end $$;

-- Returns the code to send by WhatsApp to the registered phone, and only there:
-- receiving it is the proof of identity.
create function public.issue_password_reset(p_request_id uuid)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  v_code text := private.new_code();
  v_row public.password_reset_requests;
begin
  perform private.require_admin();
  update public.password_reset_requests r set
    status = 'issued', token_hash = private.hash_code(v_code),
    expires_at = now() + interval '30 minutes', failed_attempts = 0,
    handled_by = auth.uid(),
    -- The phone may have changed since the request.
    phone = (select p.phone from public.profiles p where p.user_id = r.user_id)
  where id = p_request_id and status in ('pending', 'issued')
  returning * into v_row;
  if v_row.id is null then perform private.fail('not_found'); end if;
  perform private.audit('issue_password_reset', 'password_reset_requests',
    p_request_id::text);
  return jsonb_build_object(
    'code', v_code, 'phone', v_row.phone, 'expires_at', v_row.expires_at);
end $$;

create function public.reject_password_reset(p_request_id uuid)
returns void language plpgsql security definer set search_path = '' as $$
begin
  perform private.require_admin();
  update public.password_reset_requests set status = 'rejected', handled_by = auth.uid()
  where id = p_request_id and status in ('pending', 'issued');
  if not found then perform private.fail('not_found'); end if;
  perform private.audit('reject_password_reset', 'password_reset_requests',
    p_request_id::text);
end $$;

-- For the server only: the Edge Function that sets the new password. Consumes
-- the code, signs the user out everywhere, and returns the user id or null.
create function public.consume_password_reset(p_phone text, p_code text)
returns uuid language plpgsql security definer set search_path = '' as $$
declare
  v_row public.password_reset_requests;
begin
  select * into v_row from public.password_reset_requests
  where phone = private.normalize_phone(p_phone) and status = 'issued'
  for update;
  if v_row.id is null then return null; end if;
  if v_row.expires_at <= now() or v_row.failed_attempts >= 5 then
    update public.password_reset_requests set status = 'expired' where id = v_row.id;
    return null;
  end if;
  if v_row.token_hash is distinct from private.hash_code(p_code) then
    update public.password_reset_requests
    set failed_attempts = failed_attempts + 1 where id = v_row.id;
    return null;
  end if;
  update public.password_reset_requests set status = 'used' where id = v_row.id;
  delete from auth.sessions where user_id = v_row.user_id;
  return v_row.user_id;
end $$;

-- Account deletion ------------------------------------------------------------

-- Removes the account and personal data. Amounts and dates stay, tied to
-- nobody, because the centre's accounts depend on them.
create function private.delete_account(p_profile_id uuid)
returns void language plpgsql set search_path = '' as $$
declare
  v_profile public.profiles;
  v_ids uuid[];
  v_booking public.bookings;
  v_order public.orders;
begin
  perform private.lock_loyalty(p_profile_id);
  select * into v_profile from public.profiles where id = p_profile_id for update;
  if v_profile.id is null or v_profile.deleted_at is not null
    or v_profile.merged_into is not null
  then
    perform private.fail('not_found');
  end if;
  if exists (select 1 from public.admin_users where user_id = v_profile.user_id) then
    perform private.fail('is_admin');
  end if;

  for v_booking in select * from public.bookings
    where profile_id = p_profile_id and status in ('pending', 'confirmed') for update
  loop
    perform private.change_booking_status(v_booking, 'cancelled', 'account_deleted');
  end loop;
  for v_order in select * from public.orders
    where profile_id = p_profile_id and status = 'pending_confirmation' for update
  loop
    perform private.change_order_status(v_order, 'cancelled', 'account_deleted');
  end loop;
  -- Work or goods already on the way have to be settled first.
  if exists (select 1 from public.bookings
      where profile_id = p_profile_id and status = 'in_progress')
    or exists (select 1 from public.orders where profile_id = p_profile_id
      and status in ('preparing', 'ready_for_pickup', 'out_for_delivery'))
  then
    perform private.fail('has_active_orders');
  end if;

  select array_agg(id) into v_ids from public.profiles
  where id = p_profile_id or merged_into = p_profile_id;

  delete from public.notifications where profile_id = p_profile_id;
  delete from public.order_delivery_details d using public.orders o
  where o.id = d.order_id and o.profile_id = p_profile_id;
  update public.orders
  set customer_name = null, customer_phone = null, customer_note = null
  where profile_id = p_profile_id;
  update public.bookings set customer_note = null where profile_id = p_profile_id;
  update public.vehicles
  set plate_number = '-', image_path = null, deleted_at = coalesce(deleted_at, now())
  where profile_id = p_profile_id;
  update public.invitations set revoked_at = now()
  where profile_id = p_profile_id and used_at is null and revoked_at is null;
  update public.profiles
  set user_id = null, full_name = null, phone = null, deleted_at = now()
  where id = any (v_ids);
  delete from private.idempotency_keys where user_id = v_profile.user_id;
  delete from auth.users where id = v_profile.user_id;
end $$;

-- The app removes the customer's vehicle photos first, while still signed in.
create function public.delete_my_account()
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_profile uuid := private.current_profile_id();
begin
  if v_profile is null then perform private.fail('not_authenticated'); end if;
  perform private.delete_account(v_profile);
end $$;

-- Also frees a phone number somebody else registered.
create function public.delete_customer(p_profile_id uuid, p_reason text)
returns void language plpgsql security definer set search_path = '' as $$
begin
  perform private.require_admin();
  if coalesce(btrim(p_reason), '') = '' then perform private.fail('reason_required'); end if;
  perform private.delete_account(p_profile_id);
  perform private.audit('delete_customer', 'profiles', p_profile_id::text, null,
    jsonb_build_object('reason', p_reason));
end $$;

-- Access ----------------------------------------------------------------------

create trigger set_updated_at before update on public.password_reset_requests
  for each row execute function private.set_updated_at();
alter table public.invitations enable row level security;
alter table public.password_reset_requests enable row level security;
-- Every column except token_hash.
grant select (id, profile_id, expires_at, used_at, used_by, revoked_at,
  created_by, created_at) on public.invitations to authenticated;
grant select (id, user_id, phone, status, expires_at, failed_attempts,
  handled_by, created_at, updated_at)
  on public.password_reset_requests to authenticated;
create policy "admins read" on public.invitations
  for select to authenticated using ((select private.is_admin()));
create policy "admins read" on public.password_reset_requests
  for select to authenticated using ((select private.is_admin()));

grant execute on function public.request_password_reset(text) to anon, authenticated;
grant execute on function
  public.create_walk_in_customer(text, text, boolean),
  public.set_customer_blocked(uuid, boolean),
  public.create_invitation(uuid),
  public.redeem_invitation(text),
  public.issue_password_reset(uuid),
  public.reject_password_reset(uuid),
  public.delete_my_account(),
  public.delete_customer(uuid, text)
  to authenticated;
revoke execute on function public.consume_password_reset(text, text)
  from anon, authenticated;
grant execute on function public.consume_password_reset(text, text) to service_role;
