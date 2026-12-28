-- Oil reminders, reviews, favourites, discounts that end by themselves, the
-- test notification, and live updates.

-- Discounts that end ------------------------------------------------------------

alter table public.services add discount_ends_at timestamptz,
  add constraint services_discount_ends_check
    check (discount_ends_at is null or old_price is not null);
alter table public.products add discount_ends_at timestamptz,
  add constraint products_discount_ends_check
    check (discount_ends_at is null or old_price is not null);
grant insert (discount_ends_at), update (discount_ends_at)
  on public.products to authenticated;

-- Gives back the price from before, and takes down the offers about it.
create function private.end_discounts()
returns void language plpgsql security definer set search_path = '' as $$
begin
  update public.banners b set ends_at = now()
  where b.starts_at < now() and (b.ends_at is null or b.ends_at > now())
    and (exists (select 1 from public.products p
        where p.id = b.product_id and p.discount_ends_at <= now())
      or exists (select 1 from public.services s
        where s.id = b.service_id and s.discount_ends_at <= now()));
  update public.products
  set price = old_price, old_price = null, discount_ends_at = null
  where discount_ends_at <= now();
  update public.services
  set price = old_price, old_price = null, discount_ends_at = null
  where discount_ends_at <= now();
end $$;
create index on public.products (discount_ends_at) where discount_ends_at is not null;
create index on public.services (discount_ends_at) where discount_ends_at is not null;
select cron.schedule('end-discounts', '* * * * *', 'select private.end_discounts()');

-- Oil reminders -----------------------------------------------------------------

alter table public.app_settings add oil_change_interval_days smallint
  not null default 90 check (oil_change_interval_days between 7 and 730);
grant update (oil_change_interval_days) on public.app_settings to authenticated;

-- One for each car, or for work recorded without a car. Follows the latest oil
-- change by itself; the customer may choose another day.
create table public.oil_reminders (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.profiles,
  vehicle_id uuid references public.vehicles,
  service_record_id uuid not null references public.service_records,
  changed_on date not null,
  due_on date not null,
  -- The customer's own interval. Without one the centre's applies.
  interval_days smallint check (interval_days between 1 and 1095),
  is_enabled boolean not null default true,
  -- The last warning sent: 7, 1 or 0 days ahead.
  last_stage smallint,
  updated_at timestamptz not null default now(),
  unique nulls not distinct (profile_id, vehicle_id),
  check (due_on > changed_on)
);
create index on public.oil_reminders (vehicle_id);
create index on public.oil_reminders (service_record_id);
create index on public.oil_reminders (due_on) where is_enabled;
create trigger set_updated_at before update on public.oil_reminders
  for each row execute function private.set_updated_at();

-- A warning already behind us at p_due is not sent late.
create function private.passed_stage(p_due date)
returns smallint language sql stable set search_path = '' as $$
  select case
    when p_due < private.today() then 0
    when p_due - private.today() < 1 then 1
    when p_due - private.today() < 7 then 7 end::smallint
$$;

create function private.sync_oil_reminder(p_profile_id uuid, p_vehicle_id uuid)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_record public.service_records;
  v_day date;
  v_default integer := (select oil_change_interval_days from public.app_settings);
begin
  select r.* into v_record from public.service_records r
  join public.services s on s.id = r.service_id and s.counts_for_loyalty
  where r.profile_id = p_profile_id
    and r.vehicle_id is not distinct from p_vehicle_id and r.voided_at is null
  order by r.performed_at desc, r.id limit 1;
  if v_record.id is null then
    delete from public.oil_reminders where profile_id = p_profile_id
      and vehicle_id is not distinct from p_vehicle_id;
    return;
  end if;
  v_day := (v_record.performed_at at time zone 'Asia/Baghdad')::date;
  insert into public.oil_reminders as o
    (profile_id, vehicle_id, service_record_id, changed_on, due_on, last_stage)
  values (p_profile_id, p_vehicle_id, v_record.id, v_day, v_day + v_default,
    private.passed_stage(v_day + v_default))
  on conflict (profile_id, vehicle_id) do update set
    service_record_id = excluded.service_record_id,
    changed_on = excluded.changed_on,
    due_on = v_day + coalesce(o.interval_days, v_default),
    last_stage = private.passed_stage(v_day + coalesce(o.interval_days, v_default))
  where o.service_record_id <> excluded.service_record_id;
end $$;

create function private.follow_service_record()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if tg_op = 'UPDATE' and (old.profile_id, old.vehicle_id)
    is distinct from (new.profile_id, new.vehicle_id)
  then
    perform private.sync_oil_reminder(old.profile_id, old.vehicle_id);
  end if;
  perform private.sync_oil_reminder(new.profile_id, new.vehicle_id);
  return null;
end $$;
create trigger follow_service_record
  after insert or update of profile_id, vehicle_id, voided_at
  on public.service_records
  for each row execute function private.follow_service_record();

create function public.set_oil_reminder(
  p_id uuid, p_due_on date, p_is_enabled boolean
) returns void language plpgsql security definer set search_path = '' as $$
declare
  v_row public.oil_reminders;
begin
  select * into v_row from public.oil_reminders
  where id = p_id and profile_id = private.current_profile_id() for update;
  if v_row.id is null then perform private.fail('not_found'); end if;
  if p_due_on is null or p_is_enabled is null then
    perform private.fail('invalid_date');
  end if;
  -- An old date may stay while only the switch changes.
  if p_due_on <> v_row.due_on then
    if p_due_on < private.today() or p_due_on <= v_row.changed_on
      or p_due_on > private.today() + 730 or p_due_on - v_row.changed_on > 1095
    then
      perform private.fail('invalid_date');
    end if;
    update public.oil_reminders set due_on = p_due_on,
      interval_days = p_due_on - changed_on,
      last_stage = private.passed_stage(p_due_on)
    where id = p_id;
  end if;
  update public.oil_reminders set is_enabled = p_is_enabled where id = p_id;
end $$;

-- Warns 7 days ahead, 1 day ahead and on the day, each once.
create function private.send_oil_reminders()
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_row record;
begin
  for v_row in
    select o.id, o.profile_id, o.due_on, o.due_on - private.today() as days_left,
      s.stage, coalesce(m.name_ar, v.other_make) as make_ar,
      coalesce(m.name_en, v.other_make) as make_en,
      coalesce(d.name_ar, v.other_model) as model_ar,
      coalesce(d.name_en, v.other_model) as model_en
    from public.oil_reminders o
    left join public.vehicles v on v.id = o.vehicle_id
    left join public.vehicle_makes m on m.id = v.make_id
    left join public.vehicle_models d on d.id = v.model_id
    cross join lateral (select min(x) as stage from unnest(array[0, 1, 7]) x
      where o.due_on - private.today() <= x) s
    where o.is_enabled and o.due_on >= private.today() - 3 and s.stage is not null
      and (o.last_stage is null or o.last_stage > s.stage)
      -- Already booked.
      and not exists (select 1 from public.bookings b
        join public.booking_services bs on bs.booking_id = b.id
        where b.profile_id = o.profile_id and bs.counts_for_loyalty
          and b.vehicle_id is not distinct from coalesce(o.vehicle_id, b.vehicle_id)
          and b.status in ('pending', 'confirmed', 'in_progress'))
    for update of o
  loop
    update public.oil_reminders set last_stage = v_row.stage where id = v_row.id;
    perform private.notify(v_row.profile_id, 'reminder', v_row.id,
      'موعد تبديل الزيت', 'Oil change due',
      concat_ws(' ', nullif(concat_ws(' ', v_row.make_ar, v_row.model_ar), '') || ':',
        case v_row.stage
          when 7 then 'اقترب موعد تبديل الزيت، بقي ' || v_row.days_left || ' أيام أو أقل. احجز موعدك الآن.'
          when 1 then 'موعد تبديل الزيت غداً. احجز موعدك الآن.'
          else 'حان موعد تبديل الزيت. احجز موعدك الآن.' end),
      concat_ws(' ', nullif(concat_ws(' ', v_row.make_en, v_row.model_en), '') || ':',
        case v_row.stage
          when 7 then 'an oil change is due within ' || v_row.days_left || ' days. Book now.'
          when 1 then 'an oil change is due tomorrow. Book now.'
          else 'an oil change is due. Book now.' end));
  end loop;
end $$;
-- 09:10 in Baghdad.
select cron.schedule('oil-reminders', '10 6 * * *', 'select private.send_oil_reminders()');

select private.sync_oil_reminder(profile_id, vehicle_id) from (
  select distinct profile_id, vehicle_id from public.service_records) t;

-- Reviews -----------------------------------------------------------------------

create table public.reviews (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.profiles,
  booking_id uuid unique references public.bookings,
  order_id uuid unique references public.orders,
  rating smallint not null check (rating between 1 and 5),
  comment text check (char_length(comment) <= 500),
  created_at timestamptz not null default now(),
  check (num_nonnulls(booking_id, order_id) = 1)
);
create index on public.reviews (created_at desc);
create index on public.reviews (profile_id);

-- Once for each finished booking or order.
create function public.submit_review(
  p_rating integer, p_comment text default null,
  p_booking_id uuid default null, p_order_id uuid default null
) returns void language plpgsql security definer set search_path = '' as $$
declare
  v_customer public.profiles := private.require_customer();
begin
  if p_rating is null or p_rating not between 1 and 5 then
    perform private.fail('invalid_value');
  end if;
  if num_nonnulls(p_booking_id, p_order_id) <> 1
    or not exists (select 1 from public.bookings where id = p_booking_id
        and profile_id = v_customer.id and status = 'completed'
      union all select 1 from public.orders where id = p_order_id
        and profile_id = v_customer.id and status = 'completed')
  then
    perform private.fail('not_found');
  end if;
  insert into public.reviews (profile_id, booking_id, order_id, rating, comment)
  values (v_customer.id, p_booking_id, p_order_id, p_rating,
    nullif(btrim(p_comment), ''))
  on conflict do nothing;
  if not found then perform private.fail('already_reviewed'); end if;
end $$;

-- Favourites --------------------------------------------------------------------

create table public.favorites (
  profile_id uuid not null references public.profiles,
  product_id uuid not null references public.products on delete cascade,
  created_at timestamptz not null default now(),
  primary key (profile_id, product_id)
);
create index on public.favorites (product_id);

create function private.tell_favorites()
returns trigger language plpgsql security definer set search_path = '' as $$
declare
  v_back boolean := new.is_in_stock and not old.is_in_stock;
begin
  if not new.is_active or not (v_back or (new.price < old.price and new.is_in_stock))
  then
    return null;
  end if;
  insert into public.notifications
    (profile_id, type, entity_id, title_ar, title_en, body_ar, body_en)
  select p.id, 'product', new.id,
    case when v_back then 'توفر منتج من مفضلتك' else 'انخفض سعر منتج من مفضلتك' end,
    case when v_back then 'A favorite is back' else 'A favorite costs less' end,
    format('%s: %s د.ع', new.name_ar, to_char(new.price, 'FM999,999,999,999')),
    format('%s: %s IQD', coalesce(new.name_en, new.name_ar),
      to_char(new.price, 'FM999,999,999,999'))
  from public.favorites f join public.profiles p on p.id = f.profile_id
  where f.product_id = new.id and p.user_id is not null and not p.is_blocked;
  return null;
end $$;
create trigger tell_favorites after update of price, is_in_stock on public.products
  for each row execute function private.tell_favorites();

-- Test notification -------------------------------------------------------------

create function public.send_test_push()
returns uuid language plpgsql security definer set search_path = '' as $$
declare
  v_customer public.profiles := private.require_customer();
  v_id uuid;
begin
  if not private.allow_attempt('test-push:' || v_customer.id, 10, interval '1 hour')
  then
    perform private.fail('too_many_attempts');
  end if;
  delete from public.notifications
  where profile_id = v_customer.id and type = 'test';
  insert into public.notifications
    (profile_id, type, title_ar, title_en, body_ar, body_en)
  values (v_customer.id, 'test', 'إشعار تجريبي', 'Test notification',
    'الإشعارات تعمل على هذا الجهاز.', 'Notifications work on this device.')
  returning id into v_id;
  return v_id;
end $$;

-- How the caller's own test went: {"status", "error"}.
create function public.test_push_result(p_id uuid)
returns jsonb language sql stable security definer set search_path = '' as $$
  select jsonb_build_object('status', l.status, 'error', l.error_code)
  from public.notifications n
  join public.notification_logs l on l.notification_id = n.id
  where n.id = p_id and n.type = 'test'
    and n.profile_id = private.current_profile_id()
  order by l.attempt desc limit 1
$$;

-- What goes with a car or an account --------------------------------------------

create function private.forget_vehicle()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  delete from public.oil_reminders where vehicle_id = new.id;
  return null;
end $$;
create trigger forget_vehicle after update of deleted_at on public.vehicles
  for each row when (new.deleted_at is not null and old.deleted_at is null)
  execute function private.forget_vehicle();

create function private.forget_profile()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  delete from public.oil_reminders where profile_id = new.id;
  delete from public.favorites where profile_id = new.id;
  update public.reviews set comment = null where profile_id = new.id;
  return null;
end $$;
create trigger forget_profile after update of deleted_at on public.profiles
  for each row when (new.deleted_at is not null and old.deleted_at is null)
  execute function private.forget_profile();

-- Access ------------------------------------------------------------------------

alter table public.oil_reminders enable row level security;
alter table public.reviews enable row level security;
alter table public.favorites enable row level security;
grant select on public.oil_reminders, public.reviews, public.favorites to authenticated;
grant insert (profile_id, product_id), delete on public.favorites to authenticated;
create policy "read own or admin" on public.oil_reminders
  for select to authenticated using (
    profile_id = (select private.current_profile_id()) or (select private.is_admin()));
create policy "read own or admin" on public.reviews
  for select to authenticated using (
    profile_id = (select private.current_profile_id()) or (select private.is_admin()));
create policy "own" on public.favorites
  for all to authenticated
  using (profile_id = (select private.current_profile_id()))
  with check (profile_id = (select private.current_profile_id()));
grant execute on function
  public.set_oil_reminder(uuid, date, boolean),
  public.submit_review(integer, text, uuid, uuid),
  public.send_test_push(),
  public.test_push_result(uuid)
  to authenticated;

-- Live updates ------------------------------------------------------------------

-- Row policies decide who hears about what.
alter publication supabase_realtime add table
  public.notifications, public.bookings, public.orders, public.service_records,
  public.loyalty_accounts, public.loyalty_rewards, public.oil_reminders,
  public.reviews, public.products, public.services, public.banners,
  public.password_reset_requests;
