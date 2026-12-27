-- Opening hours, availability and bookings.

create table public.booking_settings (
  id boolean primary key default true check (id),
  capacity smallint not null default 1 check (capacity between 1 and 100),
  max_bookings_per_day smallint check (max_bookings_per_day > 0),
  max_active_per_customer smallint not null default 3
    check (max_active_per_customer > 0),
  slot_interval_minutes smallint not null default 30
    check (slot_interval_minutes between 5 and 240),
  min_notice_minutes integer not null default 60 check (min_notice_minutes >= 0),
  max_days_ahead smallint not null default 30 check (max_days_ahead between 1 and 365),
  cancel_cutoff_minutes integer not null default 120
    check (cancel_cutoff_minutes >= 0),
  updated_at timestamptz not null default now()
);
insert into public.booking_settings default values;

-- Several periods a day are allowed; a day without any is closed.
create table public.business_hours (
  id uuid primary key default gen_random_uuid(),
  weekday smallint not null check (weekday between 0 and 6), -- 0 is Sunday
  opens_at time not null,
  closes_at time not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (closes_at > opens_at),
  constraint periods_do_not_overlap exclude using gist (
    weekday extensions.gist_int2_ops with =,
    int4range(extract(epoch from opens_at)::integer,
              extract(epoch from closes_at)::integer) with &&)
);

create table public.holidays (
  id uuid primary key default gen_random_uuid(),
  starts_on date not null,
  ends_on date not null,
  name_ar text not null check (btrim(name_ar) <> ''),
  name_en text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (ends_on >= starts_on)
);
create index on public.holidays (ends_on);

create table public.bookings (
  id uuid primary key default gen_random_uuid(),
  booking_number bigint generated always as identity (start with 1001) unique,
  profile_id uuid not null references public.profiles,
  vehicle_id uuid not null references public.vehicles,
  starts_at timestamptz not null,
  ends_at timestamptz not null,
  status public.booking_status not null default 'pending',
  use_reward boolean not null default false,
  customer_note text check (char_length(customer_note) <= 500),
  cancel_reason text check (char_length(cancel_reason) <= 300),
  cancelled_by uuid,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (ends_at > starts_at)
);
create index on public.bookings (starts_at, ends_at) where status <> 'cancelled';
create index on public.bookings (profile_id, created_at desc);
create index on public.bookings (vehicle_id);
create index on public.bookings (status, starts_at);

create table public.booking_services (
  id uuid primary key default gen_random_uuid(),
  booking_id uuid not null references public.bookings on delete cascade,
  service_id uuid not null references public.services,
  -- As they were when booked.
  name_ar text not null,
  name_en text,
  price bigint not null check (price >= 0),
  price_is_starting boolean not null,
  duration_minutes smallint not null check (duration_minutes > 0),
  counts_for_loyalty boolean not null,
  unique (booking_id, service_id)
);
create index on public.booking_services (service_id);

create table public.booking_status_history (
  id bigint generated always as identity primary key,
  booking_id uuid not null references public.bookings on delete cascade,
  status public.booking_status not null,
  note text,
  changed_by uuid,
  created_at timestamptz not null default now()
);
create index on public.booking_status_history (booking_id, created_at);

-- Availability ----------------------------------------------------------------

-- Why [p_start, p_end) cannot be booked, or null when it can. Callers that go
-- on to book must hold the day's lock (see lock_booking_day).
create function private.slot_problem(p_start timestamptz, p_end timestamptz)
returns text language plpgsql stable security definer set search_path = '' as $$
declare
  v_settings public.booking_settings;
  v_from timestamp := p_start at time zone 'Asia/Baghdad';
  v_to timestamp := p_end at time zone 'Asia/Baghdad';
  v_day date := v_from::date;
  v_busiest integer;
begin
  select * into strict v_settings from public.booking_settings;

  if p_start < now() + make_interval(mins => v_settings.min_notice_minutes) then
    return 'too_soon';
  end if;
  if v_day > private.today() + v_settings.max_days_ahead then
    return 'too_far';
  end if;
  if exists (select 1 from public.holidays where v_day between starts_on and ends_on)
  then
    return 'closed';
  end if;
  -- Inside one open period, on its slot grid. Intervals instead of times, so a
  -- period may end at 24:00.
  if not exists (
    select 1 from public.business_hours h
    where h.weekday = extract(dow from v_day)
      and v_from - v_day::timestamp >= h.opens_at::interval
      and v_to - v_day::timestamp <= h.closes_at::interval
      and mod(extract(epoch from v_from - v_day::timestamp - h.opens_at::interval),
              v_settings.slot_interval_minutes * 60) = 0)
  then
    return 'closed';
  end if;
  if v_settings.max_bookings_per_day is not null and (
    select count(*) from public.bookings
    where status <> 'cancelled'
      and starts_at >= v_day::timestamp at time zone 'Asia/Baghdad'
      and starts_at < (v_day + 1)::timestamp at time zone 'Asia/Baghdad'
  ) >= v_settings.max_bookings_per_day then
    return 'day_full';
  end if;

  -- The load only rises when a booking starts, so checking those moments and
  -- the start of this one finds the peak.
  select max((
    select count(*) from public.bookings b
    where b.status <> 'cancelled'
      and b.starts_at <= t.moment and b.ends_at > t.moment)) into v_busiest
  from (
    select p_start as moment
    union
    select starts_at from public.bookings
    where status <> 'cancelled' and starts_at > p_start and starts_at < p_end
  ) t;
  if v_busiest >= v_settings.capacity then return 'slot_full'; end if;
  return null;
end $$;

-- Bookings for one day are taken one at a time, so two customers cannot both
-- see the last place as free.
create function private.lock_booking_day(p_start timestamptz)
returns void language sql volatile set search_path = '' as $$
  select pg_advisory_xact_lock(hashtextextended(
    'booking:' || (p_start at time zone 'Asia/Baghdad')::date::text, 0))
$$;

create function private.booking_minutes(p_service_ids uuid[])
returns integer language plpgsql stable set search_path = '' as $$
declare
  v_count integer;
  v_minutes integer;
begin
  select count(*), sum(s.duration_minutes) into v_count, v_minutes
  from public.services s
  join public.service_categories c on c.id = s.category_id
  where s.id = any (p_service_ids)
    and s.is_active and s.is_bookable and c.is_active;
  -- Also catches duplicates and an empty list.
  if v_count = 0 or v_count is distinct from cardinality(p_service_ids) then
    perform private.fail('service_unavailable');
  end if;
  return v_minutes;
end $$;

create function public.get_available_slots(p_date date, p_service_ids uuid[])
returns setof timestamptz language plpgsql stable security definer
set search_path = '' as $$
declare
  v_length interval := make_interval(mins => private.booking_minutes(p_service_ids));
begin
  return query
    select slot.starts_at
    from public.booking_settings s,
      public.business_hours h,
      lateral generate_series(
        p_date + h.opens_at,
        p_date + h.closes_at::interval - v_length,
        make_interval(mins => s.slot_interval_minutes)) as local_start,
      lateral (select local_start at time zone 'Asia/Baghdad' as starts_at) slot
    where h.weekday = extract(dow from p_date)
      and private.slot_problem(slot.starts_at, slot.starts_at + v_length) is null
    order by slot.starts_at;
end $$;

-- Status ----------------------------------------------------------------------

create function private.booking_status_text(
  p_status public.booking_status, out ar text, out en text
) language sql immutable set search_path = '' as $$
  select t.ar, t.en from (values
    ('pending'::public.booking_status, 'بانتظار التأكيد', 'pending'),
    ('confirmed', 'مؤكد', 'confirmed'),
    ('in_progress', 'قيد التنفيذ', 'in progress'),
    ('completed', 'مكتمل', 'completed'),
    ('cancelled', 'ملغى', 'cancelled')) t(status, ar, en)
  where t.status = p_status
$$;

-- Moves a booking, which the caller has locked, to a new status.
create function private.change_booking_status(
  p_booking public.bookings, p_status public.booking_status, p_note text default null
) returns void language plpgsql set search_path = '' as $$
declare
  v_text record;
begin
  if not coalesce(case p_booking.status
    when 'pending' then p_status in ('confirmed', 'cancelled')
    when 'confirmed' then p_status in ('in_progress', 'cancelled')
    when 'in_progress' then p_status in ('completed', 'cancelled')
    else false end, false)
  then
    perform private.fail('invalid_transition',
      jsonb_build_object('from', p_booking.status, 'to', p_status));
  end if;

  update public.bookings set
    status = p_status,
    cancel_reason = case when p_status = 'cancelled' then p_note end,
    cancelled_by = case when p_status = 'cancelled' then auth.uid() end
  where id = p_booking.id;
  insert into public.booking_status_history (booking_id, status, note, changed_by)
  values (p_booking.id, p_status, p_note, auth.uid());

  -- No need to tell customers what they just did themselves.
  if not exists (select 1 from public.profiles
    where id = p_booking.profile_id and user_id = auth.uid())
  then
    select * into v_text from private.booking_status_text(p_status);
    perform private.notify(p_booking.profile_id, 'booking', p_booking.id,
      'تحديث الحجز', 'Booking update',
      format('حجزك رقم %s: %s.', p_booking.booking_number, v_text.ar),
      format('Your booking %s is %s.', p_booking.booking_number, v_text.en));
  end if;
end $$;

create function public.cancel_booking(p_booking_id uuid, p_reason text default null)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_booking public.bookings;
begin
  select * into v_booking from public.bookings
  where id = p_booking_id and profile_id = private.current_profile_id()
  for update;
  if v_booking.id is null then perform private.fail('not_found'); end if;
  if v_booking.status not in ('pending', 'confirmed') then
    perform private.fail('invalid_transition',
      jsonb_build_object('from', v_booking.status, 'to', 'cancelled'));
  end if;
  if now() > v_booking.starts_at - (
    select make_interval(mins => cancel_cutoff_minutes) from public.booking_settings)
  then
    perform private.fail('too_late_to_cancel');
  end if;
  perform private.change_booking_status(v_booking, 'cancelled', p_reason);
end $$;

-- Completing a booking goes through complete_booking, which records payment.
create function public.set_booking_status(
  p_booking_id uuid, p_status public.booking_status, p_note text default null
) returns void language plpgsql security definer set search_path = '' as $$
declare
  v_booking public.bookings;
begin
  perform private.require_admin();
  if p_status = 'completed' then perform private.fail('use_complete_booking'); end if;
  select * into v_booking from public.bookings where id = p_booking_id for update;
  if v_booking.id is null then perform private.fail('not_found'); end if;
  perform private.change_booking_status(v_booking, p_status, p_note);
  perform private.audit('set_booking_status', 'bookings', p_booking_id::text,
    jsonb_build_object('status', v_booking.status),
    jsonb_build_object('status', p_status, 'note', p_note));
end $$;

create function public.delete_vehicle(p_vehicle_id uuid)
returns void language plpgsql security definer set search_path = '' as $$
begin
  perform 1 from public.vehicles
  where id = p_vehicle_id and profile_id = private.current_profile_id()
    and deleted_at is null
  for update;
  if not found then perform private.fail('not_found'); end if;
  if exists (select 1 from public.bookings where vehicle_id = p_vehicle_id
    and status in ('pending', 'confirmed', 'in_progress'))
  then
    perform private.fail('vehicle_has_bookings');
  end if;
  update public.vehicles set deleted_at = now(), image_path = null
  where id = p_vehicle_id;
end $$;

-- Access ----------------------------------------------------------------------

do $$
declare t text;
begin
  foreach t in array array['booking_settings', 'business_hours', 'holidays'] loop
    execute format('create trigger set_updated_at before update on public.%I
      for each row execute function private.set_updated_at()', t);
    execute format('create trigger audit_row after insert or update or delete
      on public.%I for each row execute function private.audit_row()', t);
    execute format('alter table public.%I enable row level security', t);
    execute format('grant select on public.%I to anon, authenticated', t);
    execute format('create policy "everyone reads" on public.%I
      for select to anon, authenticated using (true)', t);
    execute format('create policy "admins manage" on public.%I
      for all to authenticated using ((select private.is_admin()))
      with check ((select private.is_admin()))', t);
  end loop;
end $$;
grant update on public.booking_settings to authenticated;
grant insert, update, delete on public.business_hours, public.holidays
  to authenticated;

create trigger set_updated_at before update on public.bookings
  for each row execute function private.set_updated_at();
alter table public.bookings enable row level security;
alter table public.booking_services enable row level security;
alter table public.booking_status_history enable row level security;
grant select on public.bookings, public.booking_services,
  public.booking_status_history to authenticated;
create policy "read own or admin" on public.bookings
  for select to authenticated
  using (profile_id = (select private.current_profile_id())
    or (select private.is_admin()));
-- The subqueries are filtered by the policy on bookings.
create policy "read with booking" on public.booking_services
  for select to authenticated using (
    exists (select 1 from public.bookings b where b.id = booking_id));
create policy "read with booking" on public.booking_status_history
  for select to authenticated using (
    exists (select 1 from public.bookings b where b.id = booking_id));

grant execute on function
  public.get_available_slots(date, uuid[]),
  public.cancel_booking(uuid, text),
  public.set_booking_status(uuid, public.booking_status, text),
  public.delete_vehicle(uuid)
  to authenticated;
