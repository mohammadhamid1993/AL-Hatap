-- Discount codes for store orders.

create table public.coupons (
  id uuid primary key default gen_random_uuid(),
  -- Stored in one form: see private.coupon_code.
  code text not null unique check (code ~ '^[A-Z0-9]{3,20}$'),
  -- One of the two.
  percent smallint check (percent between 1 and 100),
  amount bigint check (amount > 0),
  -- The most a percentage can take off.
  max_discount bigint check (max_discount > 0),
  min_subtotal bigint not null default 0 check (min_subtotal >= 0),
  starts_at timestamptz not null default now(),
  ends_at timestamptz,
  max_uses integer check (max_uses > 0),
  max_uses_per_customer smallint not null default 1
    check (max_uses_per_customer > 0),
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (num_nonnulls(percent, amount) = 1),
  check (ends_at > starts_at)
);

alter table public.orders
  add coupon_id uuid references public.coupons,
  add coupon_code text,
  add discount bigint not null default 0,
  add constraint orders_discount_check check (discount between 0 and subtotal);
alter table public.orders
  alter column total set expression as (subtotal - discount + delivery_fee);
create index on public.orders (coupon_id) where coupon_id is not null;

create function private.coupon_code(p_input text)
returns text language sql immutable set search_path = '' as $$
  select upper(regexp_replace(
    translate(p_input, '٠١٢٣٤٥٦٧٨٩۰۱۲۳۴۵۶۷۸۹', '01234567890123456789'), '\s', '', 'g'))
$$;

-- What the code takes off this subtotal, or why it cannot be used. Cancelled
-- and declined orders give their use back.
create function private.use_coupon(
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
  select * into v_coupon from public.coupons
  where code = private.coupon_code(p_code) and is_active and starts_at <= now();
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

drop function public.quote_order(jsonb, public.fulfillment_method, uuid);
create function public.quote_order(
  p_items jsonb, p_fulfillment public.fulfillment_method,
  p_governorate_id uuid default null, p_coupon text default null
) returns jsonb language sql stable security definer set search_path = '' as $$
  select jsonb_build_object('subtotal', q.subtotal, 'discount', c.discount,
    'delivery_fee', q.delivery_fee,
    'total', q.subtotal - c.discount + q.delivery_fee)
  from private.quote(p_items, p_fulfillment, p_governorate_id) q,
    private.use_coupon(p_coupon, q.subtotal, private.current_profile_id()) c
$$;

drop function public.create_order(
  uuid, jsonb, public.fulfillment_method, bigint, jsonb, text);
create function public.create_order(
  p_request_id uuid, p_items jsonb, p_fulfillment public.fulfillment_method,
  p_expected_total bigint, p_delivery jsonb default null, p_note text default null,
  p_coupon text default null
) returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  v_done jsonb;
  v_customer public.profiles := private.require_customer();
  v_quote record;
  v_name text := v_customer.full_name;
  v_phone text := v_customer.phone;
  v_order public.orders;
  v_coupon record;
begin
  v_done := private.begin_request(p_request_id, 'create_order', jsonb_build_array(
    p_items, p_fulfillment, p_expected_total, p_delivery, p_note, p_coupon));
  if v_done is not null then return v_done; end if;

  if (p_fulfillment = 'delivery') is distinct from (p_delivery is not null) then
    perform private.fail('invalid_delivery');
  end if;
  if p_fulfillment = 'delivery' then
    v_name := btrim(p_delivery ->> 'name');
    v_phone := private.normalize_phone(p_delivery ->> 'phone');
    if v_phone is null then perform private.fail('invalid_phone'); end if;
    if char_length(coalesce(v_name, '')) not between 2 and 80 then
      perform private.fail('invalid_name');
    end if;
  end if;

  perform private.lock_loyalty(v_customer.id); -- one open request per customer
  if (select count(*) from public.orders where profile_id = v_customer.id
      and status = 'pending_confirmation') >= 5
  then
    perform private.fail('too_many_orders');
  end if;

  select * into v_quote from private.quote(
    p_items, p_fulfillment, (p_delivery ->> 'governorate_id')::uuid);
  -- Locked, so that the last use of a coupon goes to one order.
  perform 1 from public.coupons where code = private.coupon_code(p_coupon) for update;
  select * into v_coupon from private.use_coupon(
    p_coupon, v_quote.subtotal, v_customer.id);
  if v_quote.subtotal - v_coupon.discount + v_quote.delivery_fee is distinct from p_expected_total then
    perform private.fail('price_changed', jsonb_build_object(
      'subtotal', v_quote.subtotal, 'discount', v_coupon.discount,
      'delivery_fee', v_quote.delivery_fee,
      'total', v_quote.subtotal - v_coupon.discount + v_quote.delivery_fee));
  end if;

  insert into public.orders
    (profile_id, customer_name, customer_phone, fulfillment, subtotal,
     delivery_fee, customer_note, coupon_id, coupon_code, discount)
  values
    (v_customer.id, v_name, v_phone, p_fulfillment, v_quote.subtotal,
     v_quote.delivery_fee, nullif(btrim(p_note), ''), v_coupon.coupon_id,
     v_coupon.coupon_code, v_coupon.discount)
  returning * into v_order;
  insert into public.order_items
    (order_id, product_id, name_ar, name_en, unit_price, quantity)
  select v_order.id, i.* from private.price_items(p_items) i;
  if p_fulfillment = 'delivery' then
    insert into public.order_delivery_details
      (order_id, governorate_id, latitude, longitude, notes)
    values (v_order.id, (p_delivery ->> 'governorate_id')::uuid,
      (p_delivery ->> 'latitude')::numeric, (p_delivery ->> 'longitude')::numeric,
      nullif(btrim(p_delivery ->> 'notes'), ''));
  end if;
  insert into public.order_status_history (order_id, status, changed_by)
  values (v_order.id, 'pending_confirmation', auth.uid());

  return private.finish_request(p_request_id, jsonb_build_object(
    'id', v_order.id, 'order_number', v_order.order_number, 'total', v_order.total));
end $$;

create or replace function public.set_order_delivery_fee(p_order_id uuid, p_fee bigint)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_order public.orders;
begin
  perform private.require_admin();
  if p_fee is null or p_fee < 0 then perform private.fail('invalid_amount'); end if;
  select * into v_order from public.orders where id = p_order_id for update;
  if v_order.id is null then perform private.fail('not_found'); end if;
  if v_order.fulfillment <> 'delivery' or v_order.status <> 'pending_confirmation' then
    perform private.fail('order_not_editable');
  end if;
  if v_order.delivery_fee = p_fee then return; end if;

  update public.orders set delivery_fee = p_fee where id = p_order_id;
  perform private.audit('set_order_delivery_fee', 'orders', p_order_id::text,
    jsonb_build_object('delivery_fee', v_order.delivery_fee),
    jsonb_build_object('delivery_fee', p_fee));
  perform private.notify(v_order.profile_id, 'order', p_order_id,
    'تغيّرت رسوم التوصيل', 'Delivery fee changed',
    format('طلبك رقم %s: رسوم التوصيل %s د.ع والإجمالي %s د.ع.',
      v_order.order_number, p_fee, v_order.subtotal - v_order.discount + p_fee),
    format('Order %s: delivery is %s IQD and the total is %s IQD.',
      v_order.order_number, p_fee, v_order.subtotal - v_order.discount + p_fee));
end $$;

-- What was paid for products, after coupons.
create or replace function public.report_daily(p_from date, p_to date)
returns table (day date, orders_completed bigint, products_revenue bigint,
  delivery_revenue bigint, services_completed bigint, services_revenue bigint)
language plpgsql stable security definer set search_path = '' as $$
begin
  perform private.require_admin();
  perform private.check_period(p_from, p_to);
  return query
    with o as (
      select (completed_at at time zone 'Asia/Baghdad')::date as d,
        count(*) as n, sum(subtotal - discount) as products, sum(delivery_fee) as delivery
      from public.orders
      where status = 'completed' and completed_at >= private.day_start(p_from)
        and completed_at < private.day_start(p_to + 1)
      group by 1
    ), s as (
      select (performed_at at time zone 'Asia/Baghdad')::date as d,
        count(*) as n, sum(amount_paid) as paid
      from public.service_records
      where voided_at is null and performed_at >= private.day_start(p_from)
        and performed_at < private.day_start(p_to + 1)
      group by 1
    )
    select g::date, coalesce(o.n, 0), coalesce(o.products, 0)::bigint,
      coalesce(o.delivery, 0)::bigint, coalesce(s.n, 0), coalesce(s.paid, 0)::bigint
    from generate_series(p_from::timestamp, p_to::timestamp, interval '1 day') g
    left join o on o.d = g::date
    left join s on s.d = g::date
    order by 1;
end $$;

-- Access ------------------------------------------------------------------------

create trigger set_updated_at before update on public.coupons
  for each row execute function private.set_updated_at();
create trigger audit_row after insert or update or delete on public.coupons
  for each row execute function private.audit_row();
alter table public.coupons enable row level security;
grant select, insert, update, delete on public.coupons to authenticated;
create policy "admins manage" on public.coupons
  for all to authenticated using ((select private.is_admin()))
  with check ((select private.is_admin()));

grant execute on function
  public.quote_order(jsonb, public.fulfillment_method, uuid, text)
  to anon, authenticated;
grant execute on function
  public.create_order(uuid, jsonb, public.fulfillment_method, bigint, jsonb, text, text)
  to authenticated;
