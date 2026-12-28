begin;
\ir helpers.psql
select no_plan();
select tests.put('oil', '50000000-0000-4000-8000-000000000001');
select tests.put('car', 'a0000000-0000-4000-8000-000000000001');
select tests.put('filter', '90000000-0000-4000-8000-000000000001');
select tests.put('wipers', '90000000-0000-4000-8000-000000000002');
create function tests.reminder() returns public.oil_reminders
language sql security definer as $$
  select o from public.oil_reminders o where profile_id = tests.id('alice_profile')
    and vehicle_id = tests.id('car')
$$;
create function tests.day() returns date language sql security definer as $$
  select private.today()
$$;
create function tests.told(p_type text) returns bigint language sql security definer as $$
  select count(*) from public.notifications
  where profile_id = tests.id('alice_profile') and type::text = p_type
$$;
create function tests.visit(p_days_ago integer) returns uuid language sql as $$
  select (record_visit(gen_random_uuid(), tests.id('alice_profile'), tests.id('oil'),
    40000, tests.id('car'), now() - make_interval(days => p_days_ago)) ->> 'id')::uuid
$$;

-- Oil reminders
select tests.login(tests.id('admin'), 'aal2');
select tests.put('first', tests.visit(30)::text);
select is((tests.reminder()).due_on - (tests.reminder()).changed_on, 90,
  'an oil change starts a reminder');
select tests.put('second', tests.visit(0)::text);
select is((tests.reminder()).changed_on, tests.day(), 'the latest one counts');
select void_service_record(tests.id('second'), 'x');
select is((tests.reminder()).changed_on, tests.day() - 30,
  'a voided one gives way to the one before');

select tests.login(tests.id('bob'));
select throws_ok($$select set_oil_reminder((tests.reminder()).id, current_date + 30, true)$$,
  'P0001', 'not_found', 'nobody changes a reminder of others');
select is((select count(*) from oil_reminders), 0::bigint, 'or sees it');
select tests.login(tests.id('alice'));
select throws_ok($$select set_oil_reminder((tests.reminder()).id, current_date - 5, true)$$,
  'P0001', 'invalid_date');
select set_oil_reminder((tests.reminder()).id, tests.day() + 10, true);
select is((tests.reminder()).interval_days, 40::smallint, 'the customer chooses the day');

select tests.logout();
select private.send_oil_reminders();
select is(tests.told('reminder'), 0::bigint, 'ten days ahead is early');
update oil_reminders set due_on = tests.day() + 6;
select private.send_oil_reminders();
select private.send_oil_reminders();
select is(tests.told('reminder'), 1::bigint, 'a week ahead, once');
update oil_reminders set due_on = tests.day() + 1;
select private.send_oil_reminders();
update oil_reminders set due_on = tests.day();
select private.send_oil_reminders();
select is(tests.told('reminder'), 3::bigint, 'a day ahead and on the day');
update oil_reminders set last_stage = null, is_enabled = false;
select private.send_oil_reminders();
select is(tests.told('reminder'), 3::bigint, 'not when switched off');

select tests.login(tests.id('admin'), 'aal2');
select tests.visit(0);
select is((tests.reminder()).due_on, tests.day() + 40, 'the chosen interval stays');

-- Discounts that end
select tests.logout();
select throws_ok(format('update products set discount_ends_at = now() where id = %L',
  tests.id('filter')), '23514', null, 'no end without a discount');
update products set old_price = 12000, discount_ends_at = now() + interval '1 day'
where id = tests.id('filter');
insert into banners (id, title_ar, image_path, product_id, starts_at)
values ('60000000-0000-4000-8000-000000000009', 'خصم', 'x', tests.id('filter'),
  now() - interval '1 day');
select private.end_discounts();
select is((select price from products where id = tests.id('filter')), 10000::bigint);
update products set discount_ends_at = now() where id = tests.id('filter');
select private.end_discounts();
select results_eq(format('select price, old_price from products where id = %L',
  tests.id('filter')), 'values (12000::bigint, null::bigint)', 'the old price is back');
select ok((select ends_at <= now() from banners
  where id = '60000000-0000-4000-8000-000000000009'), 'and its offer is over');

-- Favourites
select tests.login(tests.id('alice'));
insert into favorites (profile_id, product_id) values
  (tests.id('alice_profile'), tests.id('filter')),
  (tests.id('alice_profile'), tests.id('wipers'));
select throws_ok(format('insert into favorites (profile_id, product_id) values (%L, %L)',
  tests.id('bob_profile'), tests.id('filter')), '42501');
select tests.logout();
update products set price = 9000 where id = tests.id('filter');
select is(tests.told('product'), 1::bigint, 'a lower price is told');
update products set price = 9500 where id = tests.id('filter');
update products set price = 7000 where id = tests.id('wipers');
select is(tests.told('product'), 1::bigint, 'not a higher one, or one out of stock');
update inventory set quantity = 3 where product_id = tests.id('wipers');
select is(tests.told('product'), 2::bigint, 'back in stock is told');

-- Coupons
create function tests.buy(p_total bigint, p_code text) returns jsonb language sql as $$
  select create_order(gen_random_uuid(), jsonb_build_array(jsonb_build_object(
    'product_id', tests.id('filter'), 'quantity', 2)), 'pickup', p_total,
    p_coupon => p_code)
$$;
select tests.login(tests.id('admin'), 'aal2');
insert into coupons (code, percent, max_discount, min_subtotal, max_uses)
values ('SAVE10', 10, 1500, 15000, 1);
insert into coupons (code, amount, ends_at, starts_at)
values ('OLD', 1000, now() - interval '1 day', now() - interval '2 days');
select throws_ok($$insert into coupons (code, percent, amount) values ('BOTH', 5, 5)$$, '23514');
select tests.login(tests.id('alice'));
select is((select count(*) from coupons), 0::bigint, 'customers cannot list codes');
select is(quote_order(jsonb_build_array(jsonb_build_object('product_id',
  tests.id('filter'), 'quantity', 2)), 'pickup', null, ' save١٠ '),
  '{"subtotal": 19000, "discount": 1500, "delivery_fee": 0, "total": 17500}'::jsonb);
select throws_ok($$select quote_order(jsonb_build_array(jsonb_build_object('product_id',
  tests.id('filter'), 'quantity', 1)), 'pickup', null, 'SAVE10')$$, 'P0001', 'coupon_minimum');
select throws_ok($$select tests.buy(18000, 'OLD')$$, 'P0001', 'coupon_expired');
select throws_ok($$select tests.buy(18000, 'NOPE')$$, 'P0001', 'coupon_invalid');
select throws_ok($$select tests.buy(19000, 'SAVE10')$$, 'P0001', 'price_changed');
select tests.put('order', tests.buy(17500, 'SAVE10') ->> 'id');
select results_eq(format('select discount, total from orders where id = %L',
  tests.id('order')), 'values (1500::bigint, 17500::bigint)');
select throws_ok($$select tests.buy(17500, 'SAVE10')$$, 'P0001', 'coupon_already_used');
select tests.login(tests.id('bob'));
select throws_ok($$select tests.buy(17500, 'SAVE10')$$, 'P0001', 'coupon_used_up');
select tests.login(tests.id('alice'));
select cancel_order(tests.id('order'));
select lives_ok($$select tests.buy(17500, 'SAVE10')$$, 'cancelling gives the use back');
select tests.guest();
select throws_ok($$select quote_order(jsonb_build_array(jsonb_build_object('product_id',
  tests.id('filter'), 'quantity', 2)), 'pickup', null, 'SAVE10')$$, 'P0001', 'not_authenticated');

-- Reviews
select tests.login(tests.id('alice'));
select throws_ok($$select submit_review(5, 'x', null, tests.id('order'))$$, 'P0001',
  'not_found', 'only finished orders');
select tests.logout();
update orders set status = 'completed', completed_at = now() where id = tests.id('order');
select tests.login(tests.id('bob'));
select throws_ok($$select submit_review(1, null, null, tests.id('order'))$$, 'P0001', 'not_found');
select tests.login(tests.id('alice'));
select throws_ok($$select submit_review(6, null, null, tests.id('order'))$$, 'P0001', 'invalid_value');
select lives_ok($$select submit_review(5, ' ممتاز ', null, tests.id('order'))$$);
select throws_ok($$select submit_review(4, null, null, tests.id('order'))$$, 'P0001', 'already_reviewed');
select tests.login(tests.id('admin'), 'aal2');
select is((select comment from reviews), 'ممتاز', 'the centre reads it');
select is((select sum(products_revenue) from report_daily(tests.day(), tests.day())),
  17500::numeric, 'reports count what was paid');

-- Test notification
select tests.login(tests.id('alice'));
select tests.put('test', send_test_push()::text);
select is(test_push_result(tests.id('test')) ->> 'status', 'queued');
select tests.login(tests.id('bob'));
select is(test_push_result(tests.id('test')), null, 'nobody follows a test of others');

-- Leaving
select tests.login(tests.id('alice'));
select delete_vehicle(tests.id('car'));
select is((tests.reminder()).id, null, 'no reminder without the car');
select tests.logout();
update orders set status = 'cancelled', completed_at = null where status <> 'completed';
select tests.login(tests.id('alice'));
select delete_my_account();
select tests.logout();
select is((select count(*) from favorites), 0::bigint);
select is((select comment from reviews), null);

select * from finish();
rollback;
