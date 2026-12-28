-- The nearest free times, moving a booking, and the customer's consent to extra
-- work.

-- p_except is a booking about to leave its place, which therefore counts as free.
drop function private.slot_problem(timestamptz, timestamptz);
create function private.slot_problem(
  p_start timestamptz, p_end timestamptz, p_except uuid default null
) returns text language plpgsql stable security definer set search_path = '' as $$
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
    where status <> 'cancelled' and id is distinct from p_except
      and starts_at >= v_day::timestamp at time zone 'Asia/Baghdad'
      and starts_at < (v_day + 1)::timestamp at time zone 'Asia/Baghdad'
  ) >= v_settings.max_bookings_per_day then
    return 'day_full';
  end if;

  -- The load only rises when a booking starts, so checking those moments and
  -- the start of this one finds the peak.
  select max((
    select count(*) from public.bookings b
    where b.status <> 'cancelled' and b.id is distinct from p_except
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

create function private.open_slots(
  p_date date, p_length interval, p_except uuid default null
) returns setof timestamptz language sql stable set search_path = '' as $$
  select slot.starts_at
  from public.booking_settings s,
    public.business_hours h,
    lateral generate_series(
      p_date + h.opens_at,
      p_date + h.closes_at::interval - p_length,
      make_interval(mins => s.slot_interval_minutes)) as local_start,
    lateral (select local_start at time zone 'Asia/Baghdad' as starts_at) slot
  where h.weekday = extract(dow from p_date)
    and private.slot_problem(slot.starts_at, slot.starts_at + p_length, p_except) is null
  order by slot.starts_at
$$;

create or replace function public.get_available_slots(p_date date, p_service_ids uuid[])
returns setof timestamptz language plpgsql stable security definer
set search_path = '' as $$
begin
  return query select * from private.open_slots(p_date,
    make_interval(mins => private.booking_minutes(p_service_ids)));
end $$;

-- The first free times from now on, for booking in one tap.
create function public.get_next_slots(p_service_ids uuid[], p_limit integer default 3)
returns setof timestamptz language plpgsql stable security definer
set search_path = '' as $$
declare
  v_length interval := make_interval(mins => private.booking_minutes(p_service_ids));
  v_left integer := least(greatest(coalesce(p_limit, 3), 1), 12);
  v_day date := private.today();
  v_last date := v_day + (select max_days_ahead from public.booking_settings);
  v_slot timestamptz;
begin
  while v_day <= v_last loop
    for v_slot in select * from private.open_slots(v_day, v_length) loop
      return next v_slot;
      v_left := v_left - 1;
      if v_left = 0 then return; end if;
    end loop;
    v_day := v_day + 1;
  end loop;
end $$;

-- Moving a booking --------------------------------------------------------------

-- The booking, if the caller may move it.
create function private.movable_booking(p_booking_id uuid)
returns public.bookings language plpgsql stable security definer
set search_path = '' as $$
declare
  v_booking public.bookings;
begin
  select * into v_booking from public.bookings where id = p_booking_id
    and (profile_id = private.current_profile_id() or private.can('bookings'));
  if v_booking.id is null then perform private.fail('not_found'); end if;
  return v_booking;
end $$;

create function public.get_reschedule_slots(p_booking_id uuid, p_date date)
returns setof timestamptz language plpgsql stable security definer
set search_path = '' as $$
declare
  v_booking public.bookings := private.movable_booking(p_booking_id);
begin
  return query select t from private.open_slots(
    p_date, v_booking.ends_at - v_booking.starts_at, v_booking.id) t
  where t <> v_booking.starts_at;
end $$;

-- Moved by the customer it waits for approval again; moved by the centre it is
-- approved.
create function public.reschedule_booking(p_booking_id uuid, p_starts_at timestamptz)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_booking public.bookings := private.movable_booking(p_booking_id);
  v_staff boolean := private.can('bookings');
  v_status public.booking_status;
  v_ends_at timestamptz;
  v_problem text;
begin
  if p_starts_at is null then perform private.fail('closed'); end if;
  if not v_staff then perform private.require_customer(); end if;
  select * into v_booking from public.bookings where id = p_booking_id for update;
  if v_booking.status not in ('pending', 'confirmed') then
    perform private.fail('booking_not_movable');
  end if;
  if v_booking.starts_at = p_starts_at then return; end if;
  if not v_staff then
    if now() > v_booking.starts_at - (
      select make_interval(mins => cancel_cutoff_minutes) from public.booking_settings)
    then
      perform private.fail('too_late_to_cancel');
    end if;
    if not private.allow_attempt('reschedule:' || p_booking_id, 10, interval '1 day')
    then
      perform private.fail('too_many_attempts');
    end if;
  end if;

  v_ends_at := p_starts_at + (v_booking.ends_at - v_booking.starts_at);
  perform private.lock_booking_day(p_starts_at);
  v_problem := private.slot_problem(p_starts_at, v_ends_at, p_booking_id);
  if v_problem is not null then
    perform private.fail('slot_unavailable', jsonb_build_object('reason', v_problem));
  end if;

  v_status := case when v_staff then 'confirmed' else 'pending' end;
  update public.bookings
  set starts_at = p_starts_at, ends_at = v_ends_at, status = v_status
  where id = p_booking_id;
  insert into public.booking_status_history (booking_id, status, note, changed_by)
  values (p_booking_id, v_status, 'rescheduled', auth.uid());
  if v_staff then
    perform private.notify(v_booking.profile_id, 'booking', p_booking_id,
      'تغيّر موعد حجزك', 'Your booking was moved',
      format('حجزك رقم %s أصبح في %s.', v_booking.booking_number,
        private.local_time(p_starts_at)),
      format('Booking %s is now on %s.', v_booking.booking_number,
        private.local_time(p_starts_at)));
    perform private.audit('reschedule_booking', 'bookings', p_booking_id::text,
      jsonb_build_object('starts_at', v_booking.starts_at),
      jsonb_build_object('starts_at', p_starts_at));
  end if;
end $$;

-- Extra work --------------------------------------------------------------------

create type public.extra_status as enum ('waiting', 'accepted', 'declined', 'withdrawn');

-- A fault found while working, with its price. Done only if the customer agrees.
create table public.booking_extras (
  id uuid primary key default gen_random_uuid(),
  booking_id uuid not null references public.bookings on delete cascade,
  name text not null check (char_length(btrim(name)) between 2 and 100),
  note text check (char_length(note) <= 500),
  price bigint not null check (price > 0),
  status public.extra_status not null default 'waiting',
  answered_at timestamptz,
  created_at timestamptz not null default now()
);
create index on public.booking_extras (booking_id, created_at);

create function public.propose_extra(
  p_booking_id uuid, p_name text, p_price bigint, p_note text default null
) returns uuid language plpgsql security definer set search_path = '' as $$
declare
  v_booking public.bookings;
  v_id uuid;
begin
  perform private.require_staff('bookings');
  select * into v_booking from public.bookings where id = p_booking_id for update;
  if v_booking.id is null then perform private.fail('not_found'); end if;
  if v_booking.status not in ('confirmed', 'in_progress') then
    perform private.fail('booking_not_open');
  end if;
  if p_price is null or p_price <= 0 then perform private.fail('invalid_amount'); end if;
  if char_length(coalesce(btrim(p_name), '')) not between 2 and 100 then
    perform private.fail('invalid_name');
  end if;
  insert into public.booking_extras (booking_id, name, price, note)
  values (p_booking_id, btrim(p_name), p_price, nullif(btrim(p_note), ''))
  returning id into v_id;
  perform private.audit('propose_extra', 'bookings', p_booking_id::text, null,
    jsonb_build_object('label', btrim(p_name), 'price', p_price));
  perform private.notify(v_booking.profile_id, 'extra', p_booking_id,
    'نحتاج موافقتك', 'We need your approval',
    format('%s بسعر %s د.ع. افتح الحجز للموافقة أو الرفض.', btrim(p_name),
      to_char(p_price, 'FM999,999,999,999')),
    format('%s for %s IQD. Open the booking to accept or decline.', btrim(p_name),
      to_char(p_price, 'FM999,999,999,999')));
  return v_id;
end $$;

create function public.withdraw_extra(p_id uuid)
returns void language plpgsql security definer set search_path = '' as $$
begin
  perform private.require_staff('bookings');
  update public.booking_extras set status = 'withdrawn'
  where id = p_id and status = 'waiting';
  if not found then perform private.fail('not_found'); end if;
end $$;

create function public.answer_extra(p_id uuid, p_accept boolean)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_booking public.bookings;
  v_extra public.booking_extras;
begin
  -- The booking first, as everywhere else.
  select b.* into v_booking from public.booking_extras e
  join public.bookings b on b.id = e.booking_id
  where e.id = p_id and b.profile_id = private.current_profile_id()
  for update of b;
  if v_booking.id is null or p_accept is null then perform private.fail('not_found'); end if;
  update public.booking_extras set answered_at = now(),
    status = case when p_accept then 'accepted' else 'declined' end::public.extra_status
  where id = p_id and status = 'waiting' returning * into v_extra;
  if v_extra.id is null then perform private.fail('already_answered'); end if;
  perform private.tell_staff('bookings', 'staff_booking', v_booking.id,
    case when p_accept then 'وافق الزبون على عمل إضافي' else 'رفض الزبون عملاً إضافياً' end,
    case when p_accept then 'Extra work accepted' else 'Extra work declined' end,
    format('حجز رقم %s · %s · %s د.ع', v_booking.booking_number, v_extra.name,
      to_char(v_extra.price, 'FM999,999,999,999')),
    format('Booking %s · %s · %s IQD', v_booking.booking_number, v_extra.name,
      to_char(v_extra.price, 'FM999,999,999,999')));
end $$;

-- Questions nobody answered end with the booking.
create function private.close_extras()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  update public.booking_extras set status = 'withdrawn'
  where booking_id = new.id and status = 'waiting';
  return null;
end $$;
create trigger close_extras after update of status on public.bookings
  for each row when (new.status in ('completed', 'cancelled'))
  execute function private.close_extras();

-- Extra work is recorded under its own name, without a service.
alter table public.service_records alter column service_id drop not null;
create function private.record_extras()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.service_records
    (profile_id, vehicle_id, name_ar, amount_paid, recorded_by)
  select new.profile_id, new.vehicle_id, name, price, auth.uid()
  from public.booking_extras where booking_id = new.id and status = 'accepted'
  order by created_at;
  return null;
end $$;
create trigger record_extras after update of status on public.bookings
  for each row when (new.status = 'completed' and old.status <> 'completed')
  execute function private.record_extras();

alter table public.booking_extras enable row level security;
grant select on public.booking_extras to authenticated;
create policy "read with booking" on public.booking_extras
  for select to authenticated using (
    exists (select 1 from public.bookings b where b.id = booking_id));
alter publication supabase_realtime add table public.booking_extras;

grant execute on function
  public.get_next_slots(uuid[], integer),
  public.get_reschedule_slots(uuid, date),
  public.reschedule_booking(uuid, timestamptz),
  public.propose_extra(uuid, text, bigint, text),
  public.withdraw_extra(uuid),
  public.answer_extra(uuid, boolean)
  to authenticated;
