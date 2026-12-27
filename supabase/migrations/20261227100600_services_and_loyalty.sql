-- Work actually done, and the loyalty programme derived from it.

create table public.service_records (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.profiles,
  vehicle_id uuid references public.vehicles,
  service_id uuid not null references public.services,
  booking_service_id uuid unique references public.booking_services,
  name_ar text not null,
  name_en text,
  amount_paid bigint not null check (amount_paid >= 0),
  performed_at timestamptz not null default now(),
  recorded_by uuid,
  voided_at timestamptz,
  void_reason text check (char_length(void_reason) <= 300),
  created_at timestamptz not null default now()
);
create index on public.service_records (performed_at) where voided_at is null;
create index on public.service_records (profile_id, performed_at desc);
create index on public.service_records (vehicle_id, performed_at desc);
create index on public.service_records (service_id);

-- punches counts paid oil changes not yet turned into a reward.
create table public.loyalty_accounts (
  profile_id uuid primary key references public.profiles,
  punches integer not null default 0 check (punches >= 0),
  updated_at timestamptz not null default now()
);

create table public.loyalty_rewards (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.loyalty_accounts,
  required_count smallint not null check (required_count > 0),
  status public.reward_status not null default 'available',
  earned_at timestamptz not null default now(),
  redeemed_at timestamptz,
  redeemed_record_id uuid unique references public.service_records,
  check ((status = 'redeemed')
    = (redeemed_at is not null and redeemed_record_id is not null))
);
create index on public.loyalty_rewards (profile_id, status);

create table public.loyalty_transactions (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.loyalty_accounts,
  service_record_id uuid not null unique references public.service_records,
  reward_id uuid references public.loyalty_rewards,
  voided_at timestamptz,
  created_at timestamptz not null default now(),
  check (voided_at is null or reward_id is null)
);
create index on public.loyalty_transactions (profile_id, created_at desc);
create index on public.loyalty_transactions (reward_id);

create function private.create_loyalty_account()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.loyalty_accounts (profile_id) values (new.id);
  return null;
end $$;
create trigger create_loyalty_account after insert on public.profiles
  for each row execute function private.create_loyalty_account();

-- Every loyalty change starts here, so changes to one customer are serialised.
create function private.lock_loyalty(p_profile_id uuid)
returns void language sql volatile set search_path = '' as $$
  select 1 from public.loyalty_accounts where profile_id = p_profile_id for update
$$;

-- Turns complete sets of punches into rewards and refreshes the count. The
-- caller holds the loyalty lock.
create function private.settle_loyalty(p_profile_id uuid)
returns void language plpgsql set search_path = '' as $$
declare
  v_required integer := (select loyalty_required_count from public.app_settings);
  v_open integer;
  v_reward uuid;
begin
  loop
    select count(*) into v_open from public.loyalty_transactions
    where profile_id = p_profile_id and reward_id is null and voided_at is null;
    exit when v_open < v_required;

    insert into public.loyalty_rewards (profile_id, required_count)
    values (p_profile_id, v_required) returning id into v_reward;
    update public.loyalty_transactions set reward_id = v_reward
    where id in (
      select t.id from public.loyalty_transactions t
      join public.service_records r on r.id = t.service_record_id
      where t.profile_id = p_profile_id
        and t.reward_id is null and t.voided_at is null
      order by r.performed_at, t.id
      limit v_required);
    perform private.notify(p_profile_id, 'loyalty', v_reward,
      'مكافأة الولاء', 'Loyalty reward',
      'تبديل الزيت القادم مجاني: الزيت والفلتر وأجور العمل.',
      'Your next oil change is free: oil, filter and labor.');
  end loop;
  update public.loyalty_accounts set punches = v_open, updated_at = now()
  where profile_id = p_profile_id;
end $$;

-- Records one finished service with its loyalty effect. The caller has checked
-- permissions and holds the loyalty lock.
create function private.record_service(
  p_profile_id uuid, p_vehicle_id uuid, p_service_id uuid,
  p_booking_service_id uuid, p_name_ar text, p_name_en text,
  p_counts_for_loyalty boolean, p_amount bigint, p_performed_at timestamptz,
  p_use_reward boolean, p_ignore_reward boolean
) returns uuid language plpgsql set search_path = '' as $$
declare
  v_record uuid;
  v_reward uuid;
begin
  if p_amount is null or p_amount < 0 then perform private.fail('invalid_amount'); end if;

  if p_counts_for_loyalty then
    select id into v_reward from public.loyalty_rewards
    where profile_id = p_profile_id and status = 'available'
    order by earned_at, id limit 1;
  end if;
  if p_use_reward then
    if not p_counts_for_loyalty then
      perform private.fail('reward_not_applicable');
    end if;
    if v_reward is null then perform private.fail('no_reward_available'); end if;
    if p_amount <> 0 then perform private.fail('reward_must_be_free'); end if;
  elsif v_reward is not null and p_amount > 0 and not p_ignore_reward then
    -- The customer is owed a free change: make the administrator decide.
    perform private.fail('reward_available');
  end if;

  insert into public.service_records
    (profile_id, vehicle_id, service_id, booking_service_id, name_ar, name_en,
     amount_paid, performed_at, recorded_by)
  values
    (p_profile_id, p_vehicle_id, p_service_id, p_booking_service_id, p_name_ar,
     p_name_en, p_amount, p_performed_at, auth.uid())
  returning id into v_record;

  if p_use_reward then
    update public.loyalty_rewards
    set status = 'redeemed', redeemed_at = now(), redeemed_record_id = v_record
    where id = v_reward;
  elsif p_counts_for_loyalty and p_amount > 0 then
    insert into public.loyalty_transactions (profile_id, service_record_id)
    values (p_profile_id, v_record);
    perform private.settle_loyalty(p_profile_id);
  end if;
  return v_record;
end $$;

-- Customer: create a booking --------------------------------------------------

create function public.create_booking(
  p_request_id uuid, p_vehicle_id uuid, p_service_ids uuid[],
  p_starts_at timestamptz, p_use_reward boolean default false,
  p_note text default null
) returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  v_done jsonb;
  v_customer public.profiles := private.require_customer();
  v_ends_at timestamptz;
  v_problem text;
  v_active integer;
  v_booking public.bookings;
begin
  v_done := private.begin_request(p_request_id, 'create_booking', jsonb_build_array(
    p_vehicle_id, p_service_ids, p_starts_at, p_use_reward, p_note));
  if v_done is not null then return v_done; end if;

  if p_starts_at is null then perform private.fail('closed'); end if;
  -- Locking the vehicle keeps delete_vehicle from racing with this.
  perform 1 from public.vehicles
  where id = p_vehicle_id and profile_id = v_customer.id and deleted_at is null
  for share;
  if not found then perform private.fail('vehicle_not_found'); end if;
  v_ends_at := p_starts_at
    + make_interval(mins => private.booking_minutes(p_service_ids));

  -- Serialises this customer's bookings, whichever days they are for.
  perform private.lock_loyalty(v_customer.id);
  select count(*) into v_active from public.bookings
  where profile_id = v_customer.id and status in ('pending', 'confirmed');
  if v_active >= (select max_active_per_customer from public.booking_settings) then
    perform private.fail('too_many_bookings');
  end if;

  if coalesce(p_use_reward, false) then
    if not exists (select 1 from public.services
      where id = any (p_service_ids) and counts_for_loyalty)
    then
      perform private.fail('reward_not_applicable');
    end if;
    -- Rewards already promised to other open bookings are taken.
    if (select count(*) from public.loyalty_rewards
        where profile_id = v_customer.id and status = 'available')
      <= (select count(*) from public.bookings
        where profile_id = v_customer.id and use_reward
          and status in ('pending', 'confirmed', 'in_progress'))
    then
      perform private.fail('no_reward_available');
    end if;
  end if;

  perform private.lock_booking_day(p_starts_at);
  v_problem := private.slot_problem(p_starts_at, v_ends_at);
  if v_problem is not null then
    perform private.fail('slot_unavailable', jsonb_build_object('reason', v_problem));
  end if;

  insert into public.bookings
    (profile_id, vehicle_id, starts_at, ends_at, use_reward, customer_note)
  values
    (v_customer.id, p_vehicle_id, p_starts_at, v_ends_at,
     coalesce(p_use_reward, false), nullif(btrim(p_note), ''))
  returning * into v_booking;
  insert into public.booking_services
    (booking_id, service_id, name_ar, name_en, price, price_is_starting,
     duration_minutes, counts_for_loyalty)
  select v_booking.id, id, name_ar, name_en, price, price_is_starting,
    duration_minutes, counts_for_loyalty
  from public.services where id = any (p_service_ids);
  insert into public.booking_status_history (booking_id, status, changed_by)
  values (v_booking.id, 'pending', auth.uid());

  return private.finish_request(p_request_id, jsonb_build_object(
    'id', v_booking.id, 'booking_number', v_booking.booking_number));
end $$;

-- Administrator: finish a booking or record a visit ----------------------------

-- p_amounts maps each booking_services id to the amount paid. With a reward,
-- the first loyalty service must be 0.
create function public.complete_booking(
  p_request_id uuid, p_booking_id uuid, p_amounts jsonb,
  p_use_reward boolean, p_ignore_reward boolean default false
) returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  v_done jsonb;
  v_booking public.bookings;
  v_line public.booking_services;
  v_reward_left boolean := coalesce(p_use_reward, false);
begin
  perform private.require_admin();
  v_done := private.begin_request(p_request_id, 'complete_booking',
    jsonb_build_array(p_booking_id, p_amounts, p_use_reward, p_ignore_reward));
  if v_done is not null then return v_done; end if;

  select * into v_booking from public.bookings where id = p_booking_id for update;
  if v_booking.id is null then perform private.fail('not_found'); end if;
  perform private.lock_loyalty(v_booking.profile_id);
  perform private.change_booking_status(v_booking, 'completed');

  for v_line in
    select * from public.booking_services where booking_id = p_booking_id
    order by counts_for_loyalty desc, id
  loop
    perform private.record_service(
      v_booking.profile_id, v_booking.vehicle_id, v_line.service_id, v_line.id,
      v_line.name_ar, v_line.name_en, v_line.counts_for_loyalty,
      (p_amounts ->> v_line.id::text)::bigint, now(),
      v_reward_left, coalesce(p_ignore_reward, false));
    v_reward_left := false;
  end loop;
  perform private.audit('complete_booking', 'bookings', p_booking_id::text,
    null, jsonb_build_object('amounts', p_amounts, 'use_reward', p_use_reward));
  return private.finish_request(p_request_id, jsonb_build_object('id', p_booking_id));
end $$;

create function public.record_visit(
  p_request_id uuid, p_profile_id uuid, p_service_id uuid, p_amount_paid bigint,
  p_vehicle_id uuid default null, p_performed_at timestamptz default null,
  p_use_reward boolean default false, p_ignore_reward boolean default false
) returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  v_done jsonb;
  v_service public.services;
  v_record uuid;
begin
  perform private.require_admin();
  v_done := private.begin_request(p_request_id, 'record_visit', jsonb_build_array(
    p_profile_id, p_service_id, p_amount_paid, p_vehicle_id, p_performed_at,
    p_use_reward, p_ignore_reward));
  if v_done is not null then return v_done; end if;

  -- Loyalty first, then the profile check, so a concurrent merge or deletion is
  -- either finished or not started.
  perform private.lock_loyalty(p_profile_id);
  if not exists (select 1 from public.profiles
    where id = p_profile_id and merged_into is null and deleted_at is null)
  then
    perform private.fail('customer_not_found');
  end if;
  select * into v_service from public.services where id = p_service_id;
  if v_service.id is null then perform private.fail('service_unavailable'); end if;
  if p_vehicle_id is not null and not exists (select 1 from public.vehicles
    where id = p_vehicle_id and profile_id = p_profile_id)
  then
    perform private.fail('vehicle_not_found');
  end if;
  if p_performed_at > now() then perform private.fail('invalid_date'); end if;

  v_record := private.record_service(
    p_profile_id, p_vehicle_id, p_service_id, null, v_service.name_ar,
    v_service.name_en, v_service.counts_for_loyalty, p_amount_paid,
    coalesce(p_performed_at, now()), coalesce(p_use_reward, false),
    coalesce(p_ignore_reward, false));
  perform private.audit('record_visit', 'service_records', v_record::text, null,
    jsonb_build_object('profile_id', p_profile_id, 'service_id', p_service_id,
      'amount_paid', p_amount_paid, 'use_reward', p_use_reward));
  return private.finish_request(p_request_id, jsonb_build_object('id', v_record));
end $$;

-- Corrects a wrong entry. Its punch is removed, or its reward given back.
create function public.void_service_record(p_record_id uuid, p_reason text)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_record public.service_records;
  v_reward public.loyalty_rewards;
begin
  perform private.require_admin();
  if coalesce(btrim(p_reason), '') = '' then perform private.fail('reason_required'); end if;
  select * into v_record from public.service_records where id = p_record_id;
  if v_record.id is null then perform private.fail('not_found'); end if;
  perform private.lock_loyalty(v_record.profile_id);
  select * into v_record from public.service_records
  where id = p_record_id for update;
  if v_record.voided_at is not null then perform private.fail('already_voided'); end if;

  select r.* into v_reward from public.loyalty_transactions t
  join public.loyalty_rewards r on r.id = t.reward_id
  where t.service_record_id = p_record_id;
  if v_reward.status = 'redeemed' then perform private.fail('reward_already_used'); end if;
  if v_reward.status = 'available' then
    update public.loyalty_transactions set reward_id = null
    where reward_id = v_reward.id;
    update public.loyalty_rewards set status = 'voided' where id = v_reward.id;
  end if;

  update public.service_records set voided_at = now(), void_reason = p_reason
  where id = p_record_id;
  update public.loyalty_transactions set voided_at = now()
  where service_record_id = p_record_id;
  update public.loyalty_rewards
  set status = 'available', redeemed_at = null, redeemed_record_id = null
  where redeemed_record_id = p_record_id;
  perform private.settle_loyalty(v_record.profile_id);
  perform private.audit('void_service_record', 'service_records',
    p_record_id::text, to_jsonb(v_record), jsonb_build_object('reason', p_reason));
end $$;

-- Access ----------------------------------------------------------------------

do $$
declare t text;
begin
  foreach t in array array['service_records', 'loyalty_accounts',
    'loyalty_rewards', 'loyalty_transactions']
  loop
    execute format('alter table public.%I enable row level security', t);
    execute format('grant select on public.%I to authenticated', t);
    execute format('create policy "read own or admin" on public.%I
      for select to authenticated
      using (profile_id = (select private.current_profile_id())
        or (select private.is_admin()))', t);
  end loop;
end $$;
grant execute on function
  public.create_booking(uuid, uuid, uuid[], timestamptz, boolean, text),
  public.complete_booking(uuid, uuid, jsonb, boolean, boolean),
  public.record_visit(uuid, uuid, uuid, bigint, uuid, timestamptz, boolean, boolean),
  public.void_service_record(uuid, text)
  to authenticated;
