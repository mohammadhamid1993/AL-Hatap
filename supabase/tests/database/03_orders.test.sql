begin;
\ir helpers.psql
select no_plan();
select tests.put('filter', '90000000-0000-4000-8000-000000000001'); -- 10000, stock 5
select tests.put('wipers', '90000000-0000-4000-8000-000000000002'); -- 7500, stock 0

create function tests.items(p_filter integer, p_wipers integer default 0)
returns jsonb language sql as $$
  select coalesce(jsonb_agg(jsonb_build_object('product_id', p, 'quantity', q)), '[]')
  from (values (tests.id('filter'), p_filter), (tests.id('wipers'), p_wipers)) t(p, q)
  where q <> 0
$$;
create function tests.order(p_items jsonb, p_total bigint,
  p_request uuid default gen_random_uuid()) returns jsonb language sql as $$
  select create_order(p_request, p_items, 'pickup', p_total)
$$;
create function tests.stock(p text) returns integer language sql security definer
set search_path = public, extensions as $$
  select quantity from inventory where product_id = tests.id(p)
$$;
create function tests.delivery(p_change jsonb default '{}') returns jsonb language sql as $$
  select jsonb_build_object('name', 'Alice', 'phone', '٠٧٧٠١١١١١١١',
    'governorate_id', (select id from governorates where code = 'baghdad'),
    'latitude', 33.3, 'longitude', 44.4) || p_change
$$;

-- Prices come from the server
select tests.login(tests.id('alice'));
select is(quote_order(tests.items(2, 1), 'pickup'),
  '{"subtotal": 27500, "discount": 0, "delivery_fee": 0, "total": 27500}'::jsonb);
select throws_ok('select tests.order(tests.items(2), 1)', 'P0001', 'price_changed',
  'a tampered total is refused');
select throws_ok('select tests.order(tests.items(0), 0)', 'P0001', 'invalid_items');
select throws_ok('select tests.order(tests.items(-1), -10000)', 'P0001',
  'product_unavailable', 'negative quantities are refused');
select throws_ok('select tests.order(tests.items(100), 1000000)', 'P0001',
  'product_unavailable', 'more than 99 is refused');
select throws_ok('select tests.order(tests.items(1) || tests.items(1), 20000)',
  'P0001', 'invalid_items', 'a product appears once');
select throws_ok('select tests.order(null, 0)', 'P0001', 'invalid_items');
select throws_ok('select tests.order(tests.items(1), null)', 'P0001', 'price_changed');

-- Delivery
select throws_ok($$select create_order(gen_random_uuid(), tests.items(1), 'delivery', 15000)$$,
  'P0001', 'invalid_delivery', 'delivery needs an address');
select throws_ok($$select create_order(gen_random_uuid(), tests.items(1), 'pickup',
  10000, tests.delivery())$$, 'P0001', 'invalid_delivery', 'pickup takes none');
select throws_ok($$select create_order(gen_random_uuid(), tests.items(1), 'delivery',
  15000, tests.delivery('{"latitude": 0}'))$$, '23514', null, 'outside Iraq');
select throws_ok($$select create_order(gen_random_uuid(), tests.items(1), 'delivery',
  15000, tests.delivery('{"governorate_id": null}'))$$, 'P0001', 'delivery_unavailable');
select throws_ok($$select create_order(gen_random_uuid(), tests.items(1), 'delivery',
  15000, tests.delivery('{"phone": "123"}'))$$, 'P0001', 'invalid_phone');
select is((create_order(gen_random_uuid(), tests.items(1), 'delivery', 15000,
  tests.delivery()) ->> 'total')::integer, 15000, 'the 5000 fee is added');
select is((select customer_phone from orders), '+9647701111111', 'phones are normalised');
select tests.put('delivery', (select id::text from orders));

-- Repeating a request
select tests.put('req', gen_random_uuid()::text);
select tests.put('o1', tests.order(tests.items(3), 30000, tests.id('req')) ->> 'id');
select is(tests.order(tests.items(3), 30000, tests.id('req')) ->> 'id',
  tests.id('o1')::text, 'a repeated request returns the first order');
select is((select count(*) from orders), 2::bigint, 'and creates no second one');
select is(tests.stock('filter'), 5, 'ordering does not touch stock');

-- Confirming
select tests.put('o2', tests.order(tests.items(3), 30000) ->> 'id');
select tests.put('o3', tests.order(tests.items(1, 1), 17500) ->> 'id');
select tests.login(tests.id('admin'), 'aal2');
select set_order_status(tests.id('o1'), 'preparing');
select is(tests.stock('filter'), 2, 'confirming deducts');
select throws_ok(format('select set_order_status(%L, ''preparing'')', tests.id('o1')),
  'P0001', 'invalid_transition', 'confirming twice does not deduct twice');
select throws_ok(format('select set_order_status(%L, ''preparing'')', tests.id('o2')),
  'P0001', 'insufficient_stock', 'stock cannot go negative');
select throws_ok(format('select set_order_status(%L, ''preparing'')', tests.id('o3')),
  'P0001', 'insufficient_stock', 'one missing product stops the order');
select is(tests.stock('filter'), 2, 'and nothing of it is deducted');

select ok(not (select is_in_stock from products where id = tests.id('wipers')));
select adjust_inventory(gen_random_uuid(), tests.id('wipers'), 1, 'restock');
select ok((select is_in_stock from products where id = tests.id('wipers')),
  'restocking makes the product available');
select lives_ok(format('select set_order_status(%L, ''preparing'')', tests.id('o3')));

-- Moving on
select throws_ok(format('select set_order_status(%L, ''out_for_delivery'')', tests.id('o1')),
  'P0001', 'invalid_transition', 'a pickup order is not delivered');
select throws_ok(format('select set_order_status(%L, ''completed'')', tests.id('o1')),
  'P0001', 'invalid_transition', 'steps cannot be skipped');
select throws_ok(format('select set_order_status(%L, ''rejected'')', tests.id('o2')),
  'P0001', 'reason_required');
select set_order_status(tests.id('o1'), 'ready_for_pickup');
select set_order_status(tests.id('o1'), 'cancelled', 'x');
select is(tests.stock('filter'), 4, 'cancelling returns the stock once');
select is((select array_agg(delta order by id) from inventory_movements
  where product_id = tests.id('filter')), array[-3, -1, 3], 'every movement is logged');
select set_order_status(tests.id('o2'), 'rejected', 'x');
select is(tests.stock('filter'), 4, 'rejecting returns nothing');

-- Stock corrections
select throws_ok($$select adjust_inventory(gen_random_uuid(), tests.id('filter'), -5, 'adjustment')$$,
  'P0001', 'insufficient_stock');
select throws_ok($$select adjust_inventory(gen_random_uuid(), tests.id('filter'), 5, 'order_cancelled')$$,
  'P0001', 'invalid_reason');
select adjust_inventory(tests.id('req'), tests.id('filter'), 10, 'restock');
select adjust_inventory(tests.id('req'), tests.id('filter'), 10, 'restock');
select is(tests.stock('filter'), 14, 'a repeated correction counts once');

-- Delivery fee, then location clean-up
select set_order_delivery_fee(tests.id('delivery'), 8000);
select is((select total from orders where id = tests.id('delivery')), 18000::bigint);
select throws_ok(format('select set_order_delivery_fee(%L, 1)', tests.id('o3')),
  'P0001', 'order_not_editable', 'pickup has no fee');
select set_order_status(tests.id('delivery'), 'preparing');
select throws_ok(format('select set_order_delivery_fee(%L, 0)', tests.id('delivery')),
  'P0001', 'order_not_editable', 'the price is fixed once confirmed');
select set_order_status(tests.id('delivery'), 'out_for_delivery');
select set_order_status(tests.id('delivery'), 'completed');
select is((select products_revenue + delivery_revenue from report_daily(
  (now() at time zone 'Asia/Baghdad')::date, (now() at time zone 'Asia/Baghdad')::date)),
  18000::numeric::bigint, 'only completed orders are revenue');
select tests.logout();
select private.nightly_cleanup();
select is((select count(*) from order_delivery_details), 1::bigint, 'kept for seven days');
update order_delivery_details set purge_after = now();
select private.nightly_cleanup();
select is((select count(*) from order_delivery_details), 0::bigint, 'then deleted');
select is((select count(*) from orders where id = tests.id('delivery')), 1::bigint,
  'while the order stays');

-- Customer cancellation
select tests.login(tests.id('alice'));
select throws_ok(format('select cancel_order(%L)', tests.id('o3')),
  'P0001', 'invalid_transition', 'not after confirmation');
select tests.put('o4', tests.order(tests.items(1), 10000) ->> 'id');
select lives_ok(format('select cancel_order(%L)', tests.id('o4')));

-- Search and compatibility
select tests.logout();
insert into vehicle_makes (id, name_en, name_ar) values
  ('d0000000-0000-4000-8000-000000000001', 'TestMake', 'شركة'),
  ('d0000000-0000-4000-8000-000000000002', 'OtherMake', 'أخرى');
update products set fits_all_vehicles = false where id = tests.id('filter');
insert into product_vehicle_compatibility (product_id, make_id, year_from, year_to)
values (tests.id('filter'), 'd0000000-0000-4000-8000-000000000001', 2015, 2020);
select tests.guest();
create function pg_temp.fits(p_make text, p_year integer) returns boolean language sql as $$
  select exists (select 1 from public.search_products(p_make_id => p_make::uuid,
    p_year => p_year::smallint) where id = '90000000-0000-4000-8000-000000000001')
$$;
select ok(pg_temp.fits('d0000000-0000-4000-8000-000000000001', 2020), 'last year fits');
select ok(not pg_temp.fits('d0000000-0000-4000-8000-000000000001', 2021), 'a later year does not');
select ok(not pg_temp.fits('d0000000-0000-4000-8000-000000000002', 2018), 'nor another make');
select is((select count(*) from search_products('%')), 0::bigint,
  'wildcards in a search are plain text');
select is((select count(*) from search_products('مساح')), 1::bigint);
select throws_ok('select quantity from inventory', '42501', null, 'guests never see counts');

-- Discounts
select tests.logout();
select throws_ok(format('update products set old_price = price where id = %L',
  tests.id('filter')), '23514', null, 'the price before a discount is higher');
update products set old_price = price + 5000 where id = tests.id('filter');
select tests.login(tests.id('alice'));
select is(quote_order(tests.items(1), 'pickup') ->> 'subtotal', '10000',
  'customers pay the current price');
update products set old_price = null where id = tests.id('filter');
select isnt((select old_price from products where id = tests.id('filter')), null,
  'customers cannot change it');

select * from finish();
rollback;
