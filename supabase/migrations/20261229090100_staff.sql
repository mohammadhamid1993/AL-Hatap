-- Staff with limited permissions, what staff are told, and the safety of their
-- accounts.

-- Permissions -------------------------------------------------------------------

alter table public.admin_users
  add is_owner boolean not null default false,
  add permissions text[] not null default '{}'
    check (permissions <@ array['bookings', 'orders', 'customers', 'catalog',
      'offers', 'comments', 'reports', 'settings']);
update public.admin_users set is_owner = true;

-- True for owners, and for staff who were given one of p_areas. Needs the
-- second factor and a session that has not been ended, so signing out or being
-- switched off works at once and not when the token runs out.
create function private.can(variadic p_areas text[])
returns boolean language sql stable security definer set search_path = '' as $$
  select coalesce(auth.jwt() ->> 'aal', '') = 'aal2'
    and exists (select 1 from auth.sessions s
      where s.id = (auth.jwt() ->> 'session_id')::uuid and s.user_id = auth.uid())
    and exists (select 1 from public.admin_users a
      where a.user_id = auth.uid() and a.is_active
        and (a.is_owner or a.permissions && p_areas))
$$;
grant execute on function private.can(text[]) to anon, authenticated, service_role;

-- From here on "administrator" means an owner. Whatever is not opened below by
-- name stays with owners.
create or replace function private.is_admin()
returns boolean language sql stable security definer set search_path = '' as $$
  select private.can(variadic '{}'::text[])
$$;

create function private.require_staff(variadic p_areas text[])
returns void language plpgsql stable security definer set search_path = '' as $$
begin
  if not private.can(variadic p_areas) then perform private.fail('forbidden'); end if;
end $$;

create or replace function private.grant_admin(p_phone text)
returns void language plpgsql set search_path = '' as $$
declare
  v_user uuid := (select user_id from public.profiles
    where phone = private.normalize_phone(p_phone) and user_id is not null);
begin
  if v_user is null then perform private.fail('not_found'); end if;
  insert into public.admin_users (user_id, is_owner) values (v_user, true)
  on conflict (user_id) do update set is_active = true, is_owner = true;
end $$;

-- Which permission opens which of the panel's functions.
do $$
declare
  v_row record;
  v_source text;
begin
  for v_row in select * from (values
    ('set_booking_status', '''bookings'''),
    ('complete_booking', '''bookings'''),
    ('set_order_status', '''orders'''),
    ('set_order_delivery_fee', '''orders'''),
    ('create_walk_in_customer', '''customers'''),
    ('set_customer_blocked', '''customers'''),
    ('create_invitation', '''customers'''),
    ('record_visit', '''customers'''),
    ('void_service_record', '''customers'''),
    ('issue_password_reset', '''customers'''),
    ('reject_password_reset', '''customers'''),
    ('adjust_inventory', '''catalog'''),
    ('announce_offer', '''offers'''),
    ('resend_notification', '''offers'''),
    ('report_daily', '''reports'''),
    ('report_top_products', '''reports'''),
    ('report_top_services', '''reports''')) t(name, areas)
  loop
    select pg_get_functiondef(p.oid) into strict v_source from pg_proc p
    where p.pronamespace = 'public'::regnamespace and p.proname = v_row.name;
    if v_source not like '%private.require_admin()%' then
      raise exception 'unexpected definition of %', v_row.name;
    end if;
    execute replace(v_source, 'private.require_admin()',
      format('private.require_staff(%s)', v_row.areas));
  end loop;
end $$;

-- And which of the panel's tables and files.
do $$
declare
  v_row record;
  v_areas text;
  v_sql text;
begin
  for v_row in select * from pg_policies
    where schemaname in ('public', 'storage')
      and (qual like '%private.is_admin()%' or with_check like '%private.is_admin()%')
  loop
    v_areas := case v_row.tablename
      when 'profiles' then '''bookings'', ''orders'', ''customers'', ''comments'', ''offers'''
      when 'vehicles' then case v_row.cmd
        when 'SELECT' then '''bookings'', ''customers''' else '''customers''' end
      when 'bookings' then '''bookings'', ''customers'''
      when 'service_records' then '''bookings'', ''customers'''
      when 'loyalty_accounts' then '''bookings'', ''customers'''
      when 'loyalty_rewards' then '''bookings'', ''customers'''
      when 'loyalty_transactions' then '''bookings'', ''customers'''
      when 'oil_reminders' then '''bookings'', ''customers'''
      when 'orders' then '''orders'', ''customers'''
      when 'reviews' then '''bookings'', ''orders'', ''customers'', ''comments'''
      when 'invitations' then '''customers'''
      when 'password_reset_requests' then '''customers'''
      when 'notifications' then '''offers'''
      when 'notification_logs' then '''offers'''
      when 'banners' then '''offers'''
      when 'coupons' then '''offers'''
      when 'products' then '''catalog'''
      when 'product_categories' then '''catalog'''
      when 'product_images' then '''catalog'''
      when 'product_vehicle_compatibility' then '''catalog'''
      when 'services' then '''catalog'''
      when 'service_categories' then '''catalog'''
      when 'service_images' then '''catalog'''
      when 'inventory' then '''catalog'''
      when 'inventory_movements' then '''catalog'''
      when 'app_settings' then '''settings'''
      when 'booking_settings' then '''settings'''
      when 'business_hours' then '''settings'''
      when 'holidays' then '''settings'''
      when 'delivery_settings' then '''settings'''
      when 'governorates' then '''settings'''
      when 'vehicle_makes' then '''settings'''
      when 'vehicle_models' then '''settings'''
      when 'objects' then case
        when v_row.policyname like 'catalog%' then '''catalog'', ''offers'''
        else '''bookings'', ''customers''' end
    end;
    -- Staff and the activity log stay with owners.
    continue when v_areas is null;
    v_sql := format('alter policy %I on %I.%I', v_row.policyname,
      v_row.schemaname, v_row.tablename);
    if v_row.qual is not null then
      v_sql := v_sql || format(' using (%s)', replace(v_row.qual,
        'private.is_admin()', format('private.can(%s)', v_areas)));
    end if;
    if v_row.with_check is not null then
      v_sql := v_sql || format(' with check (%s)', replace(v_row.with_check,
        'private.is_admin()', format('private.can(%s)', v_areas)));
    end if;
    execute v_sql;
  end loop;
end $$;

create or replace function public.my_admin_status()
returns jsonb language sql stable security definer set search_path = '' as $$
  select jsonb_build_object(
    'is_admin', coalesce(a.is_active, false),
    'second_factor_passed', coalesce(auth.jwt() ->> 'aal', '') = 'aal2',
    'is_owner', coalesce(a.is_active and a.is_owner, false),
    'permissions', to_jsonb(coalesce(a.permissions, '{}')),
    'profile_id', private.current_profile_id())
  from (select 1) one
  left join public.admin_users a on a.user_id = auth.uid()
$$;

-- Revenue only for those who may see reports.
create or replace function public.dashboard_summary(p_from date, p_to date)
returns jsonb language plpgsql stable security definer set search_path = '' as $$
declare
  v_from timestamptz := private.day_start(p_from);
  v_to timestamptz := private.day_start(p_to + 1);
begin
  perform private.require_staff('bookings', 'orders', 'customers', 'catalog',
    'offers', 'comments', 'reports', 'settings');
  perform private.check_period(p_from, p_to);
  return jsonb_build_object(
    'revenue', case when private.can('reports') then (
      select jsonb_build_object(
        'products', coalesce(sum(products_revenue), 0),
        'delivery', coalesce(sum(delivery_revenue), 0),
        'services', coalesce(sum(services_revenue), 0),
        'total', coalesce(
          sum(products_revenue + delivery_revenue + services_revenue), 0))
      from public.report_daily(p_from, p_to)) end,
    'orders_by_status', (select coalesce(jsonb_object_agg(status, n), '{}') from (
      select status, count(*) as n from public.orders
      where created_at >= v_from and created_at < v_to group by status) t),
    'bookings_by_status', (select coalesce(jsonb_object_agg(status, n), '{}') from (
      select status, count(*) as n from public.bookings
      where starts_at >= v_from and starts_at < v_to group by status) t),
    'new_customers', (select count(*) from public.profiles
      where created_at >= v_from and created_at < v_to
        and merged_into is null and deleted_at is null),
    'total_customers', (select count(*) from public.profiles
      where merged_into is null and deleted_at is null),
    -- What needs attention now, whatever the period.
    'orders_waiting', (select count(*) from public.orders
      where status = 'pending_confirmation'),
    'bookings_waiting', (select count(*) from public.bookings
      where status = 'pending'),
    'password_requests_waiting', (select count(*)
      from public.password_reset_requests where status = 'pending'),
    'low_stock_products', (select count(*) from public.inventory i
      join public.products p on p.id = i.product_id and p.is_active
      where i.quantity <= i.low_stock_threshold));
end $$;

-- Accounts of staff -------------------------------------------------------------

-- Browsers and phones each staff account has signed in from.
create table private.staff_devices (
  user_id uuid not null references auth.users on delete cascade,
  device text not null,
  first_seen timestamptz not null default now(),
  primary key (user_id, device)
);

-- "Chrome · Android", without version numbers, so an update is not a new device.
create function private.device_name(p_user_agent text)
returns text language sql immutable set search_path = '' as $$
  select concat_ws(' · ',
    case
      when p_user_agent ~ 'Edg' then 'Edge'
      when p_user_agent ~ 'SamsungBrowser' then 'Samsung Internet'
      when p_user_agent ~ 'OPR|Opera' then 'Opera'
      when p_user_agent ~ 'Firefox|FxiOS' then 'Firefox'
      when p_user_agent ~ 'Chrome|CriOS' then 'Chrome'
      when p_user_agent ~ 'Safari' then 'Safari'
      when p_user_agent ~ 'Dart' then 'AL-HATAP'
      when coalesce(p_user_agent, '') = '' then '?'
      else left(regexp_replace(p_user_agent, '[^A-Za-z ].*$', ''), 30) end,
    case
      when p_user_agent ~ 'Android' then 'Android'
      when p_user_agent ~ 'iPhone|iPad|iOS' then 'iOS'
      when p_user_agent ~ 'Windows' then 'Windows'
      when p_user_agent ~ 'Mac OS|Macintosh' then 'macOS'
      when p_user_agent ~ 'Linux|CrOS' then 'Linux' end)
$$;

insert into private.staff_devices (user_id, device)
select distinct s.user_id, private.device_name(s.user_agent)
from auth.sessions s join public.admin_users a on a.user_id = s.user_id;

create function public.list_staff()
returns table (user_id uuid, full_name text, phone text, is_owner boolean,
  is_active boolean, permissions text[], last_seen_at timestamptz)
language plpgsql stable security definer set search_path = '' as $$
begin
  perform private.require_admin();
  return query
    select a.user_id, p.full_name, p.phone, a.is_owner, a.is_active, a.permissions,
      (select max(coalesce(s.refreshed_at at time zone 'UTC', s.created_at))
        from auth.sessions s where s.user_id = a.user_id)
    from public.admin_users a
    left join public.profiles p on p.user_id = a.user_id
    order by a.is_owner desc, a.created_at;
end $$;

-- Gives a customer account permissions in the panel, or changes them. The
-- person still has to link an authenticator app before anything opens.
create function public.save_staff(p_phone text, p_permissions text[], p_is_active boolean)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_user uuid;
begin
  perform private.require_admin();
  select user_id into v_user from public.profiles
  where phone = private.normalize_phone(p_phone) and user_id is not null
    and not is_blocked;
  if v_user is null then perform private.fail('no_account_with_phone'); end if;
  if exists (select 1 from public.admin_users where user_id = v_user and is_owner) then
    perform private.fail('is_owner');
  end if;
  if coalesce(cardinality(p_permissions), 0) = 0 or p_is_active is null then
    perform private.fail('invalid_value');
  end if;
  insert into public.admin_users (user_id, permissions, is_active)
  values (v_user, p_permissions, p_is_active)
  on conflict (user_id) do update
  set permissions = excluded.permissions, is_active = excluded.is_active;
  if p_is_active then
    insert into private.staff_devices (user_id, device)
    select distinct user_id, private.device_name(user_agent)
    from auth.sessions where user_id = v_user
    on conflict do nothing;
  end if;
end $$;

create function public.remove_staff(p_user_id uuid)
returns void language plpgsql security definer set search_path = '' as $$
begin
  perform private.require_admin();
  delete from public.admin_users where user_id = p_user_id and not is_owner;
  if not found then perform private.fail('not_found'); end if;
  delete from private.staff_devices where user_id = p_user_id;
end $$;

-- Where the caller is signed in.
create function public.my_sessions()
returns table (id uuid, device text, ip text, started_at timestamptz,
  last_seen_at timestamptz, is_current boolean)
language sql stable security definer set search_path = '' as $$
  select s.id, private.device_name(s.user_agent), host(s.ip), s.created_at,
    coalesce(s.refreshed_at at time zone 'UTC', s.created_at),
    s.id::text = auth.jwt() ->> 'session_id'
  from auth.sessions s
  where s.user_id = auth.uid() and (s.not_after is null or s.not_after > now())
  order by 6 desc, 5 desc
$$;

-- Ends one of the caller's sessions, or every one but this. The panel closes on
-- those devices at once.
create function public.end_my_sessions(p_id uuid default null)
returns void language plpgsql security definer set search_path = '' as $$
begin
  if auth.uid() is null then perform private.fail('not_authenticated'); end if;
  delete from auth.sessions where user_id = auth.uid()
    and case when p_id is null
      then id::text is distinct from auth.jwt() ->> 'session_id' else id = p_id end;
end $$;

-- What the panel's people did, newest first. "changes" holds the old and the
-- new value of each field.
create function public.activity_log(
  p_before bigint default null, p_actor uuid default null, p_limit integer default 50
) returns table (id bigint, action text, entity_type text, entity_id text,
  actor_id uuid, actor_name text, label text, changes jsonb, created_at timestamptz)
language plpgsql stable security definer set search_path = '' as $$
begin
  perform private.require_admin();
  return query
    select l.id, l.action, l.entity_type, l.entity_id, l.actor_id, p.full_name,
      coalesce(l.after ->> 'name_ar', l.before ->> 'name_ar',
        l.after ->> 'title_ar', l.before ->> 'title_ar',
        l.after ->> 'code', l.before ->> 'code', l.after ->> 'label'),
      (select jsonb_object_agg(k, jsonb_build_array(l.before -> k, l.after -> k))
        from jsonb_object_keys(coalesce(l.after, '{}')) k
        where l.before is not null and l.before ? k and k <> 'updated_at'
          and l.before -> k is distinct from l.after -> k),
      l.created_at
    from public.audit_logs l
    left join public.profiles p on p.user_id = l.actor_id
    where l.actor_id is not null
      and (p_before is null or l.id < p_before)
      and (p_actor is null or l.actor_id = p_actor)
    order by l.id desc
    limit least(greatest(p_limit, 1), 100);
end $$;
create index on public.audit_logs (actor_id, id desc);

-- What staff are told -----------------------------------------------------------

-- Read in the panel and not in the customer app.
alter table public.notifications add for_staff boolean not null default false;

create function private.tell_staff(
  p_area text, p_type public.notification_type, p_entity_id uuid,
  p_title_ar text, p_title_en text, p_body_ar text, p_body_en text
) returns void language sql security definer set search_path = '' as $$
  insert into public.notifications
    (profile_id, type, entity_id, title_ar, title_en, body_ar, body_en, for_staff)
  select p.id, p_type, p_entity_id, p_title_ar, p_title_en, p_body_ar, p_body_en, true
  from public.admin_users a join public.profiles p on p.user_id = a.user_id
  where a.is_active and (a.is_owner or p_area = any (a.permissions))
$$;

create function private.local_time(p_at timestamptz)
returns text language sql stable set search_path = '' as $$
  select to_char(p_at at time zone 'Asia/Baghdad', 'YYYY-MM-DD HH24:MI')
$$;

-- The history row is written last, when the services are there too.
create function private.tell_staff_booking()
returns trigger language plpgsql security definer set search_path = '' as $$
declare
  v_booking public.bookings;
  v_customer public.profiles;
  v_what record;
begin
  select * into v_booking from public.bookings where id = new.booking_id;
  select * into v_customer from public.profiles where id = v_booking.profile_id;
  -- Only what customers do themselves.
  if new.changed_by is distinct from v_customer.user_id then return null; end if;
  select t.ar, t.en into v_what from (values
    ('new', 'حجز جديد', 'New booking'),
    ('rescheduled', 'تغيير موعد حجز', 'Booking moved'),
    ('cancelled', 'أُلغي حجز', 'Booking cancelled')) t(key, ar, en)
  where t.key = case when new.status = 'cancelled' then 'cancelled'
    when new.note = 'rescheduled' then 'rescheduled' else 'new' end;
  perform private.tell_staff('bookings', 'staff_booking', v_booking.id,
    v_what.ar, v_what.en,
    concat_ws(' · ', v_customer.full_name, private.local_time(v_booking.starts_at), (
      select string_agg(name_ar, '، ' order by name_ar)
      from public.booking_services where booking_id = v_booking.id)),
    concat_ws(' · ', v_customer.full_name, private.local_time(v_booking.starts_at), (
      select string_agg(coalesce(name_en, name_ar), ', ' order by name_ar)
      from public.booking_services where booking_id = v_booking.id)));
  return null;
end $$;
create trigger tell_staff after insert on public.booking_status_history
  for each row execute function private.tell_staff_booking();

create function private.tell_staff_order()
returns trigger language plpgsql security definer set search_path = '' as $$
declare
  v_order public.orders;
  v_customer public.profiles;
  v_cancelled boolean := new.status = 'cancelled';
begin
  select * into v_order from public.orders where id = new.order_id;
  select * into v_customer from public.profiles where id = v_order.profile_id;
  if new.changed_by is distinct from v_customer.user_id then return null; end if;
  perform private.tell_staff('orders', 'staff_order', v_order.id,
    case when v_cancelled then 'أُلغي طلب' else 'طلب جديد' end,
    case when v_cancelled then 'Order cancelled' else 'New order' end,
    format('%s · رقم %s · %s د.ع', v_customer.full_name, v_order.order_number,
      to_char(v_order.total, 'FM999,999,999,999')),
    format('%s · no. %s · %s IQD', v_customer.full_name, v_order.order_number,
      to_char(v_order.total, 'FM999,999,999,999')));
  return null;
end $$;
create trigger tell_staff after insert on public.order_status_history
  for each row execute function private.tell_staff_order();

create function private.tell_staff_review()
returns trigger language plpgsql security definer set search_path = '' as $$
declare
  v_name text := (select full_name from public.profiles where id = new.profile_id);
begin
  perform private.tell_staff('comments', 'staff_review',
    coalesce(new.booking_id, new.order_id), 'تقييم جديد', 'New review',
    concat_ws(' · ', v_name, new.rating || ' من 5', new.comment),
    concat_ws(' · ', v_name, new.rating || ' of 5', new.comment));
  return null;
end $$;
create trigger tell_staff after insert on public.reviews
  for each row execute function private.tell_staff_review();

create function private.tell_staff_reset()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  perform private.tell_staff('customers', 'staff_request', new.id,
    'طلب استعادة كلمة المرور', 'Password help requested',
    'من الرقم 0' || right(new.phone, 10), 'From 0' || right(new.phone, 10));
  return null;
end $$;
create trigger tell_staff after insert on public.password_reset_requests
  for each row execute function private.tell_staff_reset();

-- Someone signed in to a staff account from a device it has never used. Runs
-- when the password is accepted, so it also tells of a stolen password.
create function private.watch_staff_sessions()
returns trigger language plpgsql security definer set search_path = '' as $$
declare
  v_device text := private.device_name(new.user_agent);
  v_name text;
begin
  if not exists (select 1 from public.admin_users where user_id = new.user_id) then
    return null;
  end if;
  insert into private.staff_devices (user_id, device) values (new.user_id, v_device)
  on conflict do nothing;
  if not found then return null; end if;
  select full_name into v_name from public.profiles where user_id = new.user_id;
  insert into public.notifications
    (profile_id, type, title_ar, title_en, body_ar, body_en, for_staff)
  select p.id, 'staff_security', 'دخول من جهاز جديد', 'Sign-in from a new device',
    format('حساب %s: %s. إن لم يكن دخولك فأنهِ جلسات كل الأجهزة وغيّر كلمة المرور.',
      v_name, v_device),
    format('%s''s account: %s. If it was not you, sign out of all devices and change the password.',
      v_name, v_device), true
  from public.admin_users a join public.profiles p on p.user_id = a.user_id
  where a.is_active and (a.is_owner or a.user_id = new.user_id);
  return null;
exception when others then
  -- Watching must never stop anyone from signing in.
  raise warning 'watch_staff_sessions: %', sqlerrm;
  return null;
end $$;
create trigger watch_staff_sessions after insert on auth.sessions
  for each row execute function private.watch_staff_sessions();

grant execute on function
  public.list_staff(), public.save_staff(text, text[], boolean),
  public.remove_staff(uuid), public.my_sessions(), public.end_my_sessions(uuid),
  public.activity_log(bigint, uuid, integer)
  to authenticated;
