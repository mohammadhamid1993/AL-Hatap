-- Delivery settings and store orders. Payment is cash on hand-over.

create table public.delivery_settings (
  id boolean primary key default true check (id),
  is_enabled boolean not null default true,
  default_fee bigint not null default 5000 check (default_fee >= 0),
  updated_at timestamptz not null default now()
);
insert into public.delivery_settings default values;

create table public.governorates (
  id uuid primary key default gen_random_uuid(),
  code text not null unique check (code ~ '^[a-z_]+$'),
  name_ar text not null,
  name_en text not null,
  fee_override bigint check (fee_override >= 0),
  is_enabled boolean not null default true,
  sort_order integer not null default 0,
  updated_at timestamptz not null default now()
);

create table public.orders (
  id uuid primary key default gen_random_uuid(),
  order_number bigint generated always as identity (start with 1001) unique,
  profile_id uuid not null references public.profiles,
  -- Cleared when the customer deletes the account.
  customer_name text check (char_length(btrim(customer_name)) between 2 and 80),
  customer_phone text check (customer_phone ~ '^\+9647\d{9}$'),
  fulfillment public.fulfillment_method not null,
  status public.order_status not null default 'pending_confirmation',
  subtotal bigint not null check (subtotal >= 0),
  delivery_fee bigint not null default 0 check (delivery_fee >= 0),
  total bigint not null generated always as (subtotal + delivery_fee) stored,
  customer_note text check (char_length(customer_note) <= 500),
  status_reason text check (char_length(status_reason) <= 300),
  completed_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (fulfillment = 'delivery' or delivery_fee = 0),
  check ((status = 'completed') = (completed_at is not null))
);
create index on public.orders (profile_id, created_at desc);
create index on public.orders (status, created_at desc);
create index on public.orders (completed_at) where status = 'completed';

create table public.order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders on delete cascade,
  product_id uuid not null references public.products,
  -- As they were when ordered.
  name_ar text not null,
  name_en text,
  unit_price bigint not null check (unit_price >= 0),
  quantity integer not null check (quantity between 1 and 99),
  line_total bigint not null generated always as (unit_price * quantity) stored,
  unique (order_id, product_id)
);
create index on public.order_items (product_id);

alter table public.inventory_movements
  add foreign key (order_item_id) references public.order_items;

-- Kept apart from the order so the location can be deleted on its own.
create table public.order_delivery_details (
  order_id uuid primary key references public.orders on delete cascade,
  governorate_id uuid not null references public.governorates,
  latitude numeric(9, 6) not null check (latitude between 29 and 37.5),
  longitude numeric(9, 6) not null check (longitude between 38.7 and 48.7),
  notes text check (char_length(notes) <= 300),
  purge_after timestamptz
);
create index on public.order_delivery_details (governorate_id);
create index on public.order_delivery_details (purge_after);

create table public.order_status_history (
  id bigint generated always as identity primary key,
  order_id uuid not null references public.orders on delete cascade,
  status public.order_status not null,
  note text,
  changed_by uuid,
  created_at timestamptz not null default now()
);
create index on public.order_status_history (order_id, created_at);

-- Pricing ---------------------------------------------------------------------

-- p_items: [{"product_id": uuid, "quantity": 1..99}, ...], each product once.
create function private.price_items(p_items jsonb)
returns table (product_id uuid, name_ar text, name_en text, unit_price bigint,
  quantity integer)
language plpgsql stable set search_path = '' as $$
begin
  if jsonb_typeof(p_items) is distinct from 'array'
    or jsonb_array_length(p_items) not between 1 and 50
  then
    perform private.fail('invalid_items');
  end if;
  return query
    select p.id, p.name_ar, p.name_en, p.price, i.quantity
    from jsonb_to_recordset(p_items) as i(product_id uuid, quantity integer)
    join public.products p on p.id = i.product_id and p.is_active
    join public.product_categories c on c.id = p.category_id and c.is_active
    where i.quantity between 1 and 99;
end $$;

create function private.delivery_fee_for(p_governorate_id uuid)
returns bigint language plpgsql stable set search_path = '' as $$
declare
  v_fee bigint;
begin
  select coalesce(g.fee_override, s.default_fee) into v_fee
  from public.governorates g, public.delivery_settings s
  where g.id = p_governorate_id and g.is_enabled and s.is_enabled;
  if v_fee is null then perform private.fail('delivery_unavailable'); end if;
  return v_fee;
end $$;

create function private.quote(
  p_items jsonb, p_fulfillment public.fulfillment_method, p_governorate_id uuid,
  out subtotal bigint, out delivery_fee bigint
) language plpgsql stable set search_path = '' as $$
declare
  v_lines integer;
begin
  if p_fulfillment is null then perform private.fail('invalid_fulfillment'); end if;
  select count(*), count(*) - count(distinct i.product_id), sum(i.unit_price * i.quantity)
  into v_lines, delivery_fee, subtotal
  from private.price_items(p_items) i;
  -- A missing line is an inactive product or a bad quantity.
  if v_lines <> jsonb_array_length(p_items) then
    perform private.fail('product_unavailable');
  end if;
  if delivery_fee > 0 then perform private.fail('invalid_items'); end if;
  delivery_fee := case p_fulfillment
    when 'delivery' then private.delivery_fee_for(p_governorate_id) else 0 end;
end $$;

create function public.quote_order(
  p_items jsonb, p_fulfillment public.fulfillment_method,
  p_governorate_id uuid default null
) returns jsonb language sql stable security definer set search_path = '' as $$
  select jsonb_build_object('subtotal', q.subtotal, 'delivery_fee', q.delivery_fee,
    'total', q.subtotal + q.delivery_fee)
  from private.quote(p_items, p_fulfillment, p_governorate_id) q
$$;

-- Customer --------------------------------------------------------------------

-- p_delivery: {"name", "phone", "governorate_id", "latitude", "longitude",
-- "notes"?}, required for delivery and rejected for pickup.
create function public.create_order(
  p_request_id uuid, p_items jsonb, p_fulfillment public.fulfillment_method,
  p_expected_total bigint, p_delivery jsonb default null, p_note text default null
) returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  v_done jsonb;
  v_customer public.profiles := private.require_customer();
  v_quote record;
  v_name text := v_customer.full_name;
  v_phone text := v_customer.phone;
  v_order public.orders;
begin
  v_done := private.begin_request(p_request_id, 'create_order', jsonb_build_array(
    p_items, p_fulfillment, p_expected_total, p_delivery, p_note));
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
  if v_quote.subtotal + v_quote.delivery_fee is distinct from p_expected_total then
    perform private.fail('price_changed', jsonb_build_object(
      'subtotal', v_quote.subtotal, 'delivery_fee', v_quote.delivery_fee,
      'total', v_quote.subtotal + v_quote.delivery_fee));
  end if;

  insert into public.orders
    (profile_id, customer_name, customer_phone, fulfillment, subtotal,
     delivery_fee, customer_note)
  values
    (v_customer.id, v_name, v_phone, p_fulfillment, v_quote.subtotal,
     v_quote.delivery_fee, nullif(btrim(p_note), ''))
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

-- Status ----------------------------------------------------------------------

create function private.order_status_text(
  p_status public.order_status, out ar text, out en text
) language sql immutable set search_path = '' as $$
  select t.ar, t.en from (values
    ('pending_confirmation'::public.order_status, 'بانتظار التأكيد', 'waiting for confirmation'),
    ('preparing', 'مؤكد وقيد التجهيز', 'confirmed and being prepared'),
    ('ready_for_pickup', 'جاهز للاستلام من المركز', 'ready for pickup'),
    ('out_for_delivery', 'في الطريق إليك', 'out for delivery'),
    ('completed', 'مكتمل', 'completed'),
    ('rejected', 'تعذّر قبوله', 'declined'),
    ('cancelled', 'ملغى', 'cancelled')) t(status, ar, en)
  where t.status = p_status
$$;

-- Moves an order, which the caller has locked, to a new status together with
-- its stock.
create function private.change_order_status(
  p_order public.orders, p_status public.order_status, p_reason text default null
) returns void language plpgsql set search_path = '' as $$
declare
  v_text record;
  v_item record;
  v_missing jsonb := '[]';
  v_final boolean := p_status in ('completed', 'rejected', 'cancelled');
begin
  if not coalesce(case p_order.status
    when 'pending_confirmation' then
      p_status in ('preparing', 'rejected', 'cancelled')
    when 'preparing' then p_status = 'cancelled' or p_status =
      case p_order.fulfillment when 'pickup'
        then 'ready_for_pickup'::public.order_status else 'out_for_delivery' end
    when 'ready_for_pickup' then p_status in ('completed', 'cancelled')
    when 'out_for_delivery' then p_status in ('completed', 'cancelled')
    else false end, false)
  then
    perform private.fail('invalid_transition',
      jsonb_build_object('from', p_order.status, 'to', p_status));
  end if;

  -- Products are always taken in id order, so two orders cannot deadlock.
  if p_status = 'preparing' then
    for v_item in select * from public.order_items
      where order_id = p_order.id order by product_id
    loop
      if private.move_stock(v_item.product_id, -v_item.quantity,
        'order_confirmed', v_item.id) is null
      then
        v_missing := v_missing || jsonb_build_object(
          'product_id', v_item.product_id, 'name_ar', v_item.name_ar,
          'needed', v_item.quantity, 'available', (
            select quantity from public.inventory
            where product_id = v_item.product_id));
      end if;
    end loop;
    -- Raising undoes the lines that did succeed.
    if v_missing <> '[]' then
      perform private.fail('insufficient_stock', v_missing);
    end if;
  elsif p_status = 'cancelled' and p_order.status <> 'pending_confirmation' then
    for v_item in select * from public.order_items
      where order_id = p_order.id order by product_id
    loop
      perform private.move_stock(v_item.product_id, v_item.quantity,
        'order_cancelled', v_item.id);
    end loop;
  end if;

  update public.orders set
    status = p_status,
    status_reason = case when v_final then p_reason end,
    completed_at = case when p_status = 'completed' then now() end
  where id = p_order.id;
  insert into public.order_status_history (order_id, status, note, changed_by)
  values (p_order.id, p_status, p_reason, auth.uid());
  if v_final then
    update public.order_delivery_details set purge_after = now() + (
      select make_interval(days => delivery_retention_days) from public.app_settings)
    where order_id = p_order.id;
  end if;

  if not exists (select 1 from public.profiles
    where id = p_order.profile_id and user_id = auth.uid())
  then
    select * into v_text from private.order_status_text(p_status);
    perform private.notify(p_order.profile_id, 'order', p_order.id,
      'تحديث الطلب', 'Order update',
      format('طلبك رقم %s: %s.', p_order.order_number, v_text.ar),
      format('Your order %s is %s.', p_order.order_number, v_text.en));
  end if;
end $$;

create function public.cancel_order(p_order_id uuid, p_reason text default null)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_order public.orders;
begin
  select * into v_order from public.orders
  where id = p_order_id and profile_id = private.current_profile_id()
  for update;
  if v_order.id is null then perform private.fail('not_found'); end if;
  if v_order.status <> 'pending_confirmation' then
    perform private.fail('invalid_transition',
      jsonb_build_object('from', v_order.status, 'to', 'cancelled'));
  end if;
  perform private.change_order_status(v_order, 'cancelled', p_reason);
end $$;

-- 'preparing' confirms the order and deducts its stock.
create function public.set_order_status(
  p_order_id uuid, p_status public.order_status, p_reason text default null
) returns void language plpgsql security definer set search_path = '' as $$
declare
  v_order public.orders;
begin
  perform private.require_admin();
  if p_status = 'rejected' and coalesce(btrim(p_reason), '') = '' then
    perform private.fail('reason_required');
  end if;
  select * into v_order from public.orders where id = p_order_id for update;
  if v_order.id is null then perform private.fail('not_found'); end if;
  perform private.change_order_status(v_order, p_status, p_reason);
  perform private.audit('set_order_status', 'orders', p_order_id::text,
    jsonb_build_object('status', v_order.status),
    jsonb_build_object('status', p_status, 'reason', p_reason));
end $$;

create function public.set_order_delivery_fee(p_order_id uuid, p_fee bigint)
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
      v_order.order_number, p_fee, v_order.subtotal + p_fee),
    format('Order %s: delivery is %s IQD and the total is %s IQD.',
      v_order.order_number, p_fee, v_order.subtotal + p_fee));
end $$;

-- Access ----------------------------------------------------------------------

do $$
declare t text;
begin
  foreach t in array array['delivery_settings', 'governorates'] loop
    execute format('create trigger set_updated_at before update on public.%I
      for each row execute function private.set_updated_at()', t);
    execute format('create trigger audit_row after update on public.%I
      for each row execute function private.audit_row()', t);
    execute format('alter table public.%I enable row level security', t);
    execute format('grant select on public.%I to anon, authenticated', t);
    execute format('create policy "everyone reads" on public.%I
      for select to anon, authenticated using (true)', t);
    execute format('create policy "admins update" on public.%I
      for update to authenticated using ((select private.is_admin()))
      with check ((select private.is_admin()))', t);
  end loop;
end $$;
grant update (is_enabled, default_fee) on public.delivery_settings to authenticated;
grant update (fee_override, is_enabled, sort_order)
  on public.governorates to authenticated;

create trigger set_updated_at before update on public.orders
  for each row execute function private.set_updated_at();
alter table public.orders enable row level security;
alter table public.order_items enable row level security;
alter table public.order_delivery_details enable row level security;
alter table public.order_status_history enable row level security;
grant select on public.orders, public.order_items, public.order_delivery_details,
  public.order_status_history to authenticated;
create policy "read own or admin" on public.orders
  for select to authenticated
  using (profile_id = (select private.current_profile_id())
    or (select private.is_admin()));
-- The subqueries are filtered by the policy on orders.
create policy "read with order" on public.order_items
  for select to authenticated using (
    exists (select 1 from public.orders o where o.id = order_id));
create policy "read with order" on public.order_delivery_details
  for select to authenticated using (
    exists (select 1 from public.orders o where o.id = order_id));
create policy "read with order" on public.order_status_history
  for select to authenticated using (
    exists (select 1 from public.orders o where o.id = order_id));

grant execute on function
  public.quote_order(jsonb, public.fulfillment_method, uuid) to anon, authenticated;
grant execute on function
  public.create_order(uuid, jsonb, public.fulfillment_method, bigint, jsonb, text),
  public.cancel_order(uuid, text),
  public.set_order_status(uuid, public.order_status, text),
  public.set_order_delivery_fee(uuid, bigint)
  to authenticated;
