-- Figures for the panel. These are revenues, never profit: purchase costs are
-- not recorded.

create function private.day_start(p_day date)
returns timestamptz language sql immutable set search_path = '' as $$
  select p_day::timestamp at time zone 'Asia/Baghdad'
$$;

create function private.check_period(p_from date, p_to date)
returns void language plpgsql stable set search_path = '' as $$
begin
  if p_from is null or p_to is null or p_to < p_from or p_to - p_from > 366 then
    perform private.fail('invalid_period');
  end if;
end $$;

-- One row for every day of the period, both ends included.
create function public.report_daily(p_from date, p_to date)
returns table (day date, orders_completed bigint, products_revenue bigint,
  delivery_revenue bigint, services_completed bigint, services_revenue bigint)
language plpgsql stable security definer set search_path = '' as $$
begin
  perform private.require_admin();
  perform private.check_period(p_from, p_to);
  return query
    with o as (
      select (completed_at at time zone 'Asia/Baghdad')::date as d,
        count(*) as n, sum(subtotal) as products, sum(delivery_fee) as delivery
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

create function public.report_top_products(
  p_from date, p_to date, p_limit integer default 10
) returns table (product_id uuid, name_ar text, name_en text, quantity bigint,
  revenue bigint)
language plpgsql stable security definer set search_path = '' as $$
begin
  perform private.require_admin();
  perform private.check_period(p_from, p_to);
  return query
    select p.id, p.name_ar, p.name_en, sum(i.quantity), sum(i.line_total)::bigint
    from public.orders o
    join public.order_items i on i.order_id = o.id
    join public.products p on p.id = i.product_id
    where o.status = 'completed' and o.completed_at >= private.day_start(p_from)
      and o.completed_at < private.day_start(p_to + 1)
    group by p.id
    order by 4 desc, 5 desc, p.id
    limit least(greatest(p_limit, 1), 100);
end $$;

create function public.report_top_services(
  p_from date, p_to date, p_limit integer default 10
) returns table (service_id uuid, name_ar text, name_en text, times bigint,
  revenue bigint)
language plpgsql stable security definer set search_path = '' as $$
begin
  perform private.require_admin();
  perform private.check_period(p_from, p_to);
  return query
    select s.id, s.name_ar, s.name_en, count(*), sum(r.amount_paid)::bigint
    from public.service_records r
    join public.services s on s.id = r.service_id
    where r.voided_at is null and r.performed_at >= private.day_start(p_from)
      and r.performed_at < private.day_start(p_to + 1)
    group by s.id
    order by 4 desc, 5 desc, s.id
    limit least(greatest(p_limit, 1), 100);
end $$;

create function public.dashboard_summary(p_from date, p_to date)
returns jsonb language plpgsql stable security definer set search_path = '' as $$
declare
  v_from timestamptz := private.day_start(p_from);
  v_to timestamptz := private.day_start(p_to + 1);
begin
  perform private.require_admin();
  perform private.check_period(p_from, p_to);
  return jsonb_build_object(
    'revenue', (select jsonb_build_object(
        'products', coalesce(sum(products_revenue), 0),
        'delivery', coalesce(sum(delivery_revenue), 0),
        'services', coalesce(sum(services_revenue), 0),
        'total', coalesce(
          sum(products_revenue + delivery_revenue + services_revenue), 0))
      from public.report_daily(p_from, p_to)),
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

grant execute on function
  public.report_daily(date, date),
  public.report_top_products(date, date, integer),
  public.report_top_services(date, date, integer),
  public.dashboard_summary(date, date)
  to authenticated;
