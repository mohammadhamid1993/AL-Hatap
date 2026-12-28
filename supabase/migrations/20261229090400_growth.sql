-- Messages from the centre, invitations by link, inviting friends, customer
-- levels, and the page about the centre.

alter table public.app_settings
  add about_ar text check (char_length(about_ar) <= 1500),
  add about_en text check (char_length(about_en) <= 1500),
  -- What each of two friends gets. Without it inviting friends is off.
  add referral_amount bigint check (referral_amount > 0),
  add referral_valid_days smallint not null default 60
    check (referral_valid_days between 1 and 365);
grant update (about_ar, about_en, referral_amount, referral_valid_days)
  on public.app_settings to authenticated;

create function private.client_ip()
returns text language sql stable set search_path = '' as $$
  select coalesce(nullif(current_setting('request.headers', true), '')::jsonb
    ->> 'cf-connecting-ip', 'unknown')
$$;

-- Messages ----------------------------------------------------------------------

-- To one customer, to everyone ('all'), or to those who agreed to hear about
-- offers ('offers'). Returns how many were told.
create function public.send_message(
  p_request_id uuid, p_title text, p_body text, p_audience text,
  p_profile_id uuid default null
) returns integer language plpgsql security definer set search_path = '' as $$
declare
  v_done jsonb;
  v_title text := btrim(p_title);
  v_body text := btrim(p_body);
  v_count integer;
begin
  perform private.require_staff('offers');
  v_done := private.begin_request(p_request_id, 'send_message',
    jsonb_build_array(p_title, p_body, p_audience, p_profile_id));
  if v_done is not null then return (v_done ->> 'count')::integer; end if;
  if char_length(coalesce(v_title, '')) not between 2 and 80
    or char_length(coalesce(v_body, '')) not between 2 and 500
    or p_audience is null or p_audience not in ('one', 'all', 'offers')
    or (p_audience = 'one') <> (p_profile_id is not null)
  then
    perform private.fail('invalid_value');
  end if;
  insert into public.notifications
    (profile_id, type, title_ar, title_en, body_ar, body_en)
  select id, 'message', v_title, v_title, v_body, v_body
  from public.profiles
  where user_id is not null and not is_blocked
    and (p_audience <> 'one' or id = p_profile_id)
    and (p_audience <> 'offers' or marketing_opt_in);
  get diagnostics v_count = row_count;
  if p_audience = 'one' and v_count = 0 then perform private.fail('no_account'); end if;
  perform private.audit('send_message', 'notifications', p_profile_id::text, null,
    jsonb_build_object('label', v_title, 'audience', p_audience, 'customers', v_count));
  perform private.finish_request(p_request_id, jsonb_build_object('count', v_count));
  return v_count;
end $$;

-- Invitations by link -----------------------------------------------------------

-- Who an invitation is for, so its link can open a filled-in sign-up form. The
-- code is the secret; without it nothing is said. has_account tells the app to
-- offer signing in instead.
create function public.invitation_info(p_code text)
returns jsonb language plpgsql security definer set search_path = '' as $$
begin
  if not private.allow_attempt('invite-ip:' || private.client_ip(), 60, interval '1 hour')
  then
    return null;
  end if;
  return (
    select jsonb_build_object('full_name', p.full_name, 'phone', p.phone,
      'has_account', exists (select 1 from public.profiles a
        where a.phone = p.phone and a.user_id is not null))
    from public.invitations i join public.profiles p on p.id = i.profile_id
    where i.token_hash = private.hash_code(p_code) and i.used_at is null
      and i.revoked_at is null and i.expires_at > now());
end $$;

-- Coupons of one customer -------------------------------------------------------

alter table public.coupons add profile_id uuid references public.profiles;
create index on public.coupons (profile_id) where profile_id is not null;

create or replace function private.use_coupon(
  p_code text, p_subtotal bigint, p_profile_id uuid,
  out coupon_id uuid, out coupon_code text, out discount bigint
) language plpgsql stable set search_path = '' as $$
declare
  v_coupon public.coupons;
  v_uses integer;
  v_mine integer;
begin
  discount := 0;
  if coalesce(private.coupon_code(p_code), '') = '' then return; end if;
  if p_profile_id is null then perform private.fail('not_authenticated'); end if;
  select * into v_coupon from public.coupons c
  where c.code = private.coupon_code(p_code) and c.is_active and c.starts_at <= now()
    and coalesce(c.profile_id, p_profile_id) = p_profile_id;
  if v_coupon.id is null then perform private.fail('coupon_invalid'); end if;
  if v_coupon.ends_at <= now() then perform private.fail('coupon_expired'); end if;
  if p_subtotal < v_coupon.min_subtotal then
    perform private.fail('coupon_minimum',
      jsonb_build_object('minimum', v_coupon.min_subtotal));
  end if;
  select count(*), count(*) filter (where o.profile_id = p_profile_id)
  into v_uses, v_mine from public.orders o
  where o.coupon_id = v_coupon.id and o.status not in ('cancelled', 'rejected');
  if v_mine >= v_coupon.max_uses_per_customer then
    perform private.fail('coupon_already_used');
  end if;
  if v_uses >= v_coupon.max_uses then perform private.fail('coupon_used_up'); end if;

  coupon_id := v_coupon.id;
  coupon_code := v_coupon.code;
  discount := least(p_subtotal, coalesce(v_coupon.amount,
    least(p_subtotal * v_coupon.percent / 100, v_coupon.max_discount)));
end $$;

-- The caller's own coupons that can still be used.
create function public.my_coupons()
returns table (code text, amount bigint, percent smallint, ends_at timestamptz)
language sql stable security definer set search_path = '' as $$
  select c.code, c.amount, c.percent, c.ends_at from public.coupons c
  where c.profile_id = private.current_profile_id() and c.is_active
    and c.starts_at <= now() and (c.ends_at is null or c.ends_at > now())
    and not exists (select 1 from public.orders o where o.coupon_id = c.id
      and o.status not in ('cancelled', 'rejected'))
  order by c.ends_at nulls last, c.code
$$;

-- Inviting friends --------------------------------------------------------------

alter table public.profiles add referral_code text unique
  default left(private.new_code(), 7);

create table public.referrals (
  friend_id uuid primary key references public.profiles,
  inviter_id uuid not null references public.profiles,
  created_at timestamptz not null default now(),
  rewarded_at timestamptz,
  check (friend_id <> inviter_id)
);
create index on public.referrals (inviter_id, created_at desc);
alter table public.referrals enable row level security;
grant select on public.referrals to authenticated;
create policy "read own or staff" on public.referrals
  for select to authenticated using (
    inviter_id = (select private.current_profile_id())
    or friend_id = (select private.current_profile_id())
    or (select private.can('customers')));

-- A new customer names who invited them. Once, before any work was done.
-- Failures are returned, not raised, so that the attempt stays counted.
create function public.use_referral_code(p_code text)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  v_customer public.profiles := private.require_customer();
  v_inviter uuid;
  v_error text;
begin
  if not private.allow_attempt('referral:' || v_customer.id, 10, interval '1 hour') then
    return jsonb_build_object('ok', false, 'error', 'too_many_attempts');
  end if;
  select id into v_inviter from public.profiles
  where referral_code = upper(btrim(p_code)) and user_id is not null
    and not is_blocked and id <> v_customer.id;
  v_error := case
    when (select referral_amount from public.app_settings) is null
      or v_inviter is null then 'invalid_code'
    when v_customer.created_at < now() - interval '30 days' or v_customer.visits > 0
      then 'not_a_new_customer' end;
  if v_error is null then
    insert into public.referrals (friend_id, inviter_id)
    values (v_customer.id, v_inviter) on conflict do nothing;
    if not found then v_error := 'already_invited'; end if;
  end if;
  return jsonb_strip_nulls(
    jsonb_build_object('ok', v_error is null, 'error', v_error));
end $$;

create function private.reward_referral(p_friend_id uuid)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_settings public.app_settings;
  v_inviter uuid;
  v_person uuid;
  v_code text;
begin
  select * into v_settings from public.app_settings;
  if v_settings.referral_amount is null then return; end if;
  update public.referrals set rewarded_at = now()
  where friend_id = p_friend_id and rewarded_at is null
  returning inviter_id into v_inviter;
  if v_inviter is null then return; end if;
  foreach v_person in array array[v_inviter, p_friend_id] loop
    -- Someone who deleted their account meanwhile gets nothing.
    continue when not exists (select 1 from public.profiles
      where id = v_person and user_id is not null);
    v_code := 'F' || private.new_code();
    insert into public.coupons (code, amount, ends_at, max_uses, profile_id)
    values (v_code, v_settings.referral_amount,
      now() + make_interval(days => v_settings.referral_valid_days), 1, v_person);
    perform private.notify(v_person, 'referral', null,
      'هدية دعوة صديق', 'A gift for inviting a friend',
      format('قسيمة بقيمة %s د.ع لمشترياتك من المتجر: %s',
        to_char(v_settings.referral_amount, 'FM999,999,999,999'), v_code),
      format('A coupon worth %s IQD for the store: %s',
        to_char(v_settings.referral_amount, 'FM999,999,999,999'), v_code));
  end loop;
end $$;

-- Levels ------------------------------------------------------------------------

create table public.customer_levels (
  id text primary key check (id in ('silver', 'gold', 'diamond')),
  -- Days with paid or free work done at the centre.
  min_visits smallint not null unique check (min_visits > 0),
  perks_ar text check (char_length(perks_ar) <= 300),
  perks_en text check (char_length(perks_en) <= 300),
  updated_at timestamptz not null default now()
);
insert into public.customer_levels (id, min_visits) values
  ('silver', 3), ('gold', 8), ('diamond', 15);
create trigger set_updated_at before update on public.customer_levels
  for each row execute function private.set_updated_at();
create trigger audit_row after update on public.customer_levels
  for each row execute function private.audit_row();
alter table public.customer_levels enable row level security;
grant select on public.customer_levels to anon, authenticated;
create policy "everyone reads" on public.customer_levels
  for select to anon, authenticated using (true);

create function public.save_customer_levels(p_levels jsonb)
returns void language plpgsql security definer set search_path = '' as $$
begin
  perform private.require_staff('settings');
  if (select count(*) from jsonb_to_recordset(p_levels) as l(id text, min_visits integer)
      where id in ('silver', 'gold', 'diamond') and min_visits > 0) <> 3
    or not coalesce((p_levels -> 0 ->> 'min_visits')::integer
      < (p_levels -> 1 ->> 'min_visits')::integer
      and (p_levels -> 1 ->> 'min_visits')::integer
      < (p_levels -> 2 ->> 'min_visits')::integer
      and p_levels -> 0 ->> 'id' = 'silver' and p_levels -> 1 ->> 'id' = 'gold', false)
  then
    perform private.fail('invalid_levels');
  end if;
  -- Out of the way first, so that swapped values do not collide.
  update public.customer_levels set min_visits = min_visits + 20000;
  update public.customer_levels c set min_visits = l.min_visits,
    perks_ar = nullif(btrim(l.perks_ar), ''), perks_en = nullif(btrim(l.perks_en), '')
  from jsonb_to_recordset(p_levels)
    as l(id text, min_visits smallint, perks_ar text, perks_en text)
  where l.id = c.id;
end $$;

alter table public.profiles add visits integer not null default 0;
create function private.count_visits(p_profile_id uuid)
returns void language sql security definer set search_path = '' as $$
  update public.profiles set visits = (
    select count(distinct (performed_at at time zone 'Asia/Baghdad')::date)
    from public.service_records
    where profile_id = p_profile_id and voided_at is null)
  where id = p_profile_id
$$;
select private.count_visits(profile_id) from (
  select distinct profile_id from public.service_records) t;

create or replace function private.follow_service_record()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if tg_op = 'UPDATE' and (old.profile_id, old.vehicle_id)
    is distinct from (new.profile_id, new.vehicle_id)
  then
    perform private.sync_oil_reminder(old.profile_id, old.vehicle_id);
    perform private.count_visits(old.profile_id);
  end if;
  perform private.sync_oil_reminder(new.profile_id, new.vehicle_id);
  perform private.count_visits(new.profile_id);
  if tg_op = 'INSERT' and new.amount_paid > 0 then
    perform private.reward_referral(new.profile_id);
  end if;
  return null;
end $$;

create function private.forget_referrals()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  delete from public.referrals where rewarded_at is null
    and (friend_id = new.id or inviter_id = new.id);
  update public.coupons set is_active = false where profile_id = new.id and is_active;
  return null;
end $$;
create trigger forget_referrals after update of deleted_at on public.profiles
  for each row when (new.deleted_at is not null and old.deleted_at is null)
  execute function private.forget_referrals();

grant execute on function public.invitation_info(text) to anon, authenticated;
grant execute on function
  public.send_message(uuid, text, text, text, uuid), public.my_coupons(),
  public.use_referral_code(text), public.save_customer_levels(jsonb)
  to authenticated;
