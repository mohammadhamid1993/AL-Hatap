begin;
\ir helpers.psql
select no_plan();
select tests.put('oil', '50000000-0000-4000-8000-000000000001');

-- Registration
select throws_ok($$select tests.new_user('15551234567', 'Foreign')$$, 'P0001', 'invalid_phone');
select throws_ok($$insert into auth.users (id, email, raw_user_meta_data)
  values (gen_random_uuid(), 'someone@gmail.com', '{"full_name": "Someone"}')$$,
  'P0001', 'invalid_phone', 'only addresses made from a phone can sign up');
select throws_ok($$update auth.users set email = '07709999999@gmail.com'
  where id = tests.id('alice')$$, 'P0001', 'login_is_fixed');
select throws_ok($$update auth.users set email_change = 'real@example.com'
  where id = tests.id('alice')$$, 'P0001', 'login_is_fixed');
select throws_ok($$select tests.new_user('07704444444', '')$$, 'P0001', 'invalid_name');
select throws_ok($$select tests.new_user('07701111111', 'Again')$$, '23505', null,
  'one account per phone');
select is(private.normalize_phone(input), '+9647701234567', input) from unnest(array[
  '07701234567', '7701234567', '+9647701234567', '009647701234567',
  '9647701234567', '+964 0770 123 4567', '0770-123-4567', '٠٧٧٠١٢٣٤٥٦٧',
  '۰۷۷۰۱۲۳۴۵۶۷', U&'\202A07701234567\202C']) input;
select is(private.normalize_phone(input), null, 'not a phone: ' || input) from unnest(array[
  '', '0770123456', '077012345678', '06701234567', '+15551234567', '0770123456a']) input;

-- A walk-in customer with history and Bob's phone does not become Bob
select tests.login(tests.id('admin'), 'aal2');
select throws_ok($$select create_walk_in_customer('Bob', '07702222222')$$,
  'P0001', 'account_exists', 'the panel points at the existing account');
select tests.put('walk_in', create_walk_in_customer('Bob', '07702222222', true)::text);
select throws_ok($$select create_walk_in_customer('Bob', '07702222222', true)$$,
  'P0001', 'customer_exists');
insert into vehicles (profile_id, other_make, other_model, year, plate_number)
values (tests.id('walk_in'), 'W', 'W', 2019, 'W1');
select record_visit(gen_random_uuid(), tests.id('walk_in'), tests.id('oil'), 40000)
from generate_series(1, 6);
select record_visit(gen_random_uuid(), tests.id('bob_profile'), tests.id('oil'), 40000)
from generate_series(1, 4);
select tests.login(tests.id('bob'));
select is((select punches from loyalty_accounts), 4,
  'a matching phone alone links nothing');

-- Invitations
select tests.login(tests.id('admin'), 'aal2');
select throws_ok(format('select create_invitation(%L)', tests.id('bob_profile')),
  'P0001', 'not_a_walk_in_customer');
select tests.put('old', create_invitation(tests.id('walk_in')) ->> 'code');
select tests.put('code', create_invitation(tests.id('walk_in')) ->> 'code');
select tests.login(tests.id('bob'));
select is(redeem_invitation(current_setting('tests.old')) ->> 'error', 'invalid_code',
  'a new code replaces the old one');
select is(redeem_invitation(lower(current_setting('tests.code'))), '{"ok": true}'::jsonb);
select is((select punches from loyalty_accounts), 1, 'six and four are a reward and one');
select is((select count(*) from loyalty_rewards where status = 'available'), 1::bigint);
select is((select count(*) from service_records), 10::bigint, 'history moved');
select is((select count(*) from vehicles), 2::bigint, 'vehicles moved');
select is(redeem_invitation(current_setting('tests.code')) ->> 'error', 'invalid_code',
  'a code works once');
select tests.login(tests.id('admin'), 'aal2');
select throws_ok(format('select record_visit(gen_random_uuid(), %L, %L, 1)',
  tests.id('walk_in'), tests.id('oil')), 'P0001', 'customer_not_found',
  'the merged record is closed');

-- Guessing
select tests.login(tests.id('alice'));
select redeem_invitation('WRONG') from generate_series(1, 10);
select is(redeem_invitation('WRONG') ->> 'error', 'too_many_attempts');

-- Password help
select tests.guest();
select lives_ok($$select request_password_reset('07709999999')$$,
  'an unknown phone gets the same answer');
select lives_ok($$select request_password_reset('07701111111')$$);
select lives_ok($$select request_password_reset('07701111111')$$);
select lives_ok($$select request_password_reset('07703333333')$$);
select tests.logout();
select is((select count(*) from password_reset_requests), 1::bigint,
  'one open request, none for strangers or administrators');
insert into auth.sessions (id, user_id) values (gen_random_uuid(), tests.id('alice'));

select tests.login(tests.id('admin'), 'aal2');
select tests.put('reset', issue_password_reset(id) ->> 'code') from password_reset_requests;
select tests.logout();
select is(consume_password_reset('07701111111', 'WRONG'), null);
select is(consume_password_reset('07702222222', current_setting('tests.reset')), null,
  'a code is tied to its phone');
select is(consume_password_reset('07701111111', current_setting('tests.reset')),
  tests.id('alice'));
select is((select count(*) from auth.sessions where user_id = tests.id('alice')),
  0::bigint, 'signed out everywhere');
select is(consume_password_reset('07701111111', current_setting('tests.reset')), null,
  'a code works once');

select request_password_reset('07701111111');
select tests.login(tests.id('admin'), 'aal2');
select tests.put('reset', issue_password_reset(id) ->> 'code')
from password_reset_requests where status = 'pending';
select tests.logout();
select consume_password_reset('07701111111', 'WRONG') from generate_series(1, 5);
select is(consume_password_reset('07701111111', current_setting('tests.reset')), null,
  'five wrong tries close the code');

-- Deleting an account
select tests.login(tests.id('bob'));
select create_booking(gen_random_uuid(), 'b0000000-0000-4000-8000-000000000001',
  array[tests.id('oil')], tests.at(2, '10:00'));
select create_order(gen_random_uuid(),
  '[{"product_id": "90000000-0000-4000-8000-000000000001", "quantity": 1}]',
  'pickup', 10000);
select tests.logout();
select tests.put('order', (select id::text from orders));
select tests.login(tests.id('admin'), 'aal2');
select set_order_status(tests.id('order'), 'preparing');
select tests.login(tests.id('bob'));
select throws_ok('select delete_my_account()', 'P0001', 'has_active_orders');
select tests.login(tests.id('admin'), 'aal2');
select throws_ok(format('select delete_customer(%L, '''')', tests.id('bob_profile')),
  'P0001', 'reason_required');
select set_order_status(tests.id('order'), 'ready_for_pickup');
select set_order_status(tests.id('order'), 'completed');
select tests.login(tests.id('bob'));
select lives_ok('select delete_my_account()');
select throws_ok('select delete_my_account()', 'P0001', 'not_authenticated',
  'an old token no longer reaches anything');
select tests.logout();
select is((select count(*) from auth.users where id = tests.id('bob')), 0::bigint);
select is_empty($$select 1 from profiles where full_name = 'Bob' or phone = '+9647702222222'$$,
  'no name or phone is left, merged record included');
select is_empty(format('select 1 from vehicles where profile_id = %L and plate_number <> ''-''',
  tests.id('bob_profile')));
select is((select status from bookings where profile_id = tests.id('bob_profile')),
  'cancelled', 'open bookings are cancelled');
select is((select row(total, customer_name, customer_phone)::text from orders),
  '(10000,,)', 'the amount stays, tied to nobody');
select lives_ok($$select tests.new_user('07702222222', 'New owner')$$,
  'the phone can register again');

select tests.login(tests.id('admin'), 'aal2');
select throws_ok('select delete_my_account()', 'P0001', 'is_admin');

-- Making an administrator
select tests.logout();
select throws_ok($$select private.grant_admin('07708888888')$$, 'P0001', 'not_found');
select private.grant_admin('07701111111');
select tests.login(tests.id('alice'), 'aal2');
select lives_ok('select dashboard_summary(current_date, current_date)');

select * from finish();
rollback;
