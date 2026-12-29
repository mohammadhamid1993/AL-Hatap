begin;
\ir helpers.psql
select no_plan();

-- Structure -------------------------------------------------------------------

select is_empty($$
  select c.relname from pg_class c
  where c.relnamespace = 'public'::regnamespace and c.relkind in ('r', 'p')
    and not c.relrowsecurity
$$, 'every public table has row security');

select is_empty($$
  select c.relname from pg_class c
  where c.relnamespace = 'public'::regnamespace and c.relkind in ('v', 'm')
$$, 'no views that could bypass row security');

select set_eq($$
  select p.proname::text from pg_proc p
  where p.pronamespace = 'public'::regnamespace
    and has_function_privilege('anon', p.oid, 'execute')
$$, array['search_products', 'quote_order', 'request_password_reset',
  'get_comments', 'invitation_info'],
  'guests can call only the functions meant for them');

select set_eq($$
  select p.proname::text from pg_proc p
  where p.pronamespace = 'private'::regnamespace
    and has_function_privilege('authenticated', p.oid, 'execute')
$$, array['is_admin', 'current_profile_id', 'valid_specs', 'escape_like', 'can'],
  'signed-in users can run only the private helpers policies need');

select ok(not has_function_privilege('authenticated',
  'public.consume_password_reset(text, text)', 'execute'),
  'consuming a reset code is reserved for the server');
select ok(not has_function_privilege('authenticated', name, 'execute'),
  name || ' is reserved for the server') from unnest(array[
    'public.claim_pushes(integer)',
    'public.record_push(uuid, text, text, boolean)',
    'public.pushes_to_check(integer)',
    'public.record_push_delivery(text, boolean, text)',
    'public.record_push_event(text, text, boolean, text)']) name;

select is_empty($$
  select p.oid::regprocedure::text from pg_proc p
  where p.pronamespace in ('public'::regnamespace, 'private'::regnamespace)
    and not coalesce(p.proconfig, '{}') @> array['search_path=""']
$$, 'every function pins search_path');

select is_empty($$
  select g.table_name, g.privilege_type from information_schema.role_table_grants g
  where g.table_schema = 'public' and g.grantee = 'anon'
    and g.privilege_type <> 'SELECT'
$$, 'guests can write to no table');

select ok(
  not has_column_privilege('authenticated', 'invitations', 'token_hash', 'select')
  and not has_column_privilege('authenticated', 'password_reset_requests',
    'token_hash', 'select'),
  'code hashes are not readable');

select is_empty($$
  select c.conrelid::regclass::text, c.conname from pg_constraint c
  where c.contype = 'f' and c.connamespace = 'public'::regnamespace
    and not exists (
      select 1 from pg_index i where i.indrelid = c.conrelid
        and (i.indkey::smallint[])[0:cardinality(c.conkey) - 1] @> c.conkey)
$$, 'every foreign key is indexed');

create extension if not exists plpgsql_check with schema extensions;
select is_empty($$
  select p.oid::regprocedure::text, r.message
  from pg_proc p
  join pg_language l on l.oid = p.prolang and l.lanname = 'plpgsql',
  lateral extensions.plpgsql_check_function_tb(p.oid,
    relid => coalesce((select tgrelid from pg_trigger
      where tgfoid = p.oid and not tgisinternal limit 1), 0),
    newtable => (select tgnewtable from pg_trigger
      where tgfoid = p.oid and not tgisinternal limit 1),
    fatal_errors => false) r
  where p.pronamespace in ('public'::regnamespace, 'private'::regnamespace)
    and r.level = 'error'
$$, 'functions reference only things that exist');

-- One record of everything for Alice and nothing for Bob ------------------------

select tests.login(tests.id('alice'));
select create_booking(gen_random_uuid(), 'a0000000-0000-4000-8000-000000000001',
  array['50000000-0000-4000-8000-000000000001']::uuid[], tests.at(2, '10:00'));
select create_order(gen_random_uuid(),
  '[{"product_id": "90000000-0000-4000-8000-000000000001", "quantity": 1}]',
  'delivery', 15000, jsonb_build_object('name', 'Alice', 'phone', '07701111111',
    'governorate_id', (select id from governorates where code = 'baghdad'),
    'latitude', 33.3, 'longitude', 44.4));
select tests.login(tests.id('admin'), 'aal2');
select record_visit(gen_random_uuid(), tests.id('alice_profile'),
  '50000000-0000-4000-8000-000000000001', 40000);
select set_booking_status(id, 'confirmed') from bookings;

create temp table owned (name text);
insert into owned values ('profiles'), ('vehicles'), ('bookings'),
  ('booking_services'), ('booking_status_history'), ('orders'), ('order_items'),
  ('order_delivery_details'), ('order_status_history'), ('service_records'),
  ('loyalty_accounts'), ('loyalty_transactions'), ('notifications');
select tests.logout();
grant select on owned to anon, authenticated;

create function tests.count_rows(p_table text, p_where text default 'true')
returns bigint language plpgsql as $$
declare n bigint;
begin
  execute format('select count(*) from public.%I where %s', p_table, p_where) into n;
  return n;
end $$;

select tests.login(tests.id('alice'));
select cmp_ok(tests.count_rows(name), '>', 0::bigint, 'Alice sees her ' || name)
from owned;

select tests.login(tests.id('bob'));
select is(tests.count_rows(name), case when name in
    ('profiles', 'vehicles', 'loyalty_accounts') then 1 else 0 end::bigint,
  'Bob sees only his own ' || name)
from owned;
select is(tests.count_rows('profiles', format('id = %L', tests.id('alice_profile'))),
  0::bigint, 'Bob cannot look up Alice by id');

select tests.guest();
select throws_ok(format('select 1 from public.%I', name), '42501', null,
  'guests cannot read ' || name)
from owned;

-- Bob against Alice's records ---------------------------------------------------

select tests.logout();
select tests.put('booking', (select id::text from bookings));
select tests.put('order', (select id::text from orders));
select tests.login(tests.id('bob'));
select throws_ok(format('select cancel_booking(%L)', tests.id('booking')),
  'P0001', 'not_found', 'Bob cannot cancel Alice''s booking');
select throws_ok(format('select cancel_order(%L)', tests.id('order')),
  'P0001', 'not_found', 'Bob cannot cancel Alice''s order');
select throws_ok(
  $$select delete_vehicle('a0000000-0000-4000-8000-000000000001')$$,
  'P0001', 'not_found', 'Bob cannot delete Alice''s vehicle');
select throws_ok($$select create_booking(gen_random_uuid(),
    'a0000000-0000-4000-8000-000000000001',
    array['50000000-0000-4000-8000-000000000001']::uuid[], tests.at(3, '10:00'))$$,
  'P0001', 'vehicle_not_found', 'Bob cannot book with Alice''s vehicle');
select throws_ok(format($$insert into vehicles
    (profile_id, other_make, other_model, year, plate_number)
    values (%L, 'X', 'X', 2020, 'X')$$, tests.id('alice_profile')),
  '42501', null, 'Bob cannot add a vehicle to Alice');
select lives_ok($$update vehicles set plate_number = 'HACK'
  where id = 'a0000000-0000-4000-8000-000000000001'$$);
select lives_ok($$update profiles set full_name = 'HACK'
  where full_name = 'Alice'$$);
select tests.logout();
select is((select plate_number from vehicles
  where id = 'a0000000-0000-4000-8000-000000000001'), 'A1',
  'Bob''s update did not reach Alice''s vehicle');
select is((select full_name from profiles where id = tests.id('alice_profile')),
  'Alice', 'Bob''s update did not reach Alice''s profile');

-- Customers against protected data ----------------------------------------------

select tests.login(tests.id('bob'));
select throws_ok(statement, '42501', null, 'denied: ' || statement)
from (values
  ('update profiles set phone = ''+9647709999999'''),
  ('update profiles set is_blocked = false'),
  ('update profiles set user_id = null'),
  ('update vehicles set profile_id = gen_random_uuid()'),
  ('update vehicles set deleted_at = null'),
  ('insert into admin_users (user_id) values (auth.uid())'),
  ('update admin_users set is_active = true'),
  ('update bookings set status = ''confirmed'''),
  ('insert into bookings (profile_id) values (null)'),
  ('update orders set subtotal = 1'),
  ('update order_items set unit_price = 1'),
  ('delete from orders'),
  ('update loyalty_accounts set punches = 9'),
  ('insert into loyalty_transactions (profile_id) values (null)'),
  ('insert into loyalty_rewards (profile_id) values (null)'),
  ('insert into service_records (profile_id) values (null)'),
  ('update inventory set quantity = 100'),
  ('update products set is_in_stock = true'),
  ('insert into inventory_movements (product_id) values (null)'),
  ('insert into notifications (profile_id) values (null)'),
  ('update notifications set body_ar = ''x'''),
  ('insert into audit_logs (action) values (''x'')'),
  ('delete from audit_logs'),
  ('select token_hash from invitations'),
  ('update profiles set visits = 99'),
  ('update profiles set referral_code = ''X'''),
  ('insert into comments (body) values (''x'')'),
  ('update booking_extras set status = ''accepted'''),
  ('insert into referrals (friend_id) values (null)'),
  ('update products set likes_count = 99'),
  ('select * from private.idempotency_keys'),
  ('select * from auth.users'),
  ('select private.fail(''x'')'),
  ('select private.move_stock(gen_random_uuid(), 1, ''restock'')')
) t(statement);

-- Catalogue tables accept writes from the role, so the policy must stop these.
select is_empty(statement || ' returning 1', 'no effect: ' || statement)
from (values
  ('update services set price = 1'),
  ('delete from services'),
  ('update products set price = 1'),
  ('delete from products'),
  ('update app_settings set loyalty_required_count = 1'),
  ('update booking_settings set capacity = 100'),
  ('update delivery_settings set default_fee = 0'),
  ('update governorates set fee_override = 0'),
  ('delete from business_hours')
) t(statement);
select throws_ok($$insert into services (category_id, name_ar, price, duration_minutes)
  values ('c0000000-0000-4000-8000-000000000001', 'x', 1, 30)$$, '42501', null,
  'customers cannot add services');

create temp table admin_calls (call text) on commit drop;
insert into admin_calls values
  ('adjust_inventory(gen_random_uuid(), gen_random_uuid(), 1, ''restock'')'),
  ('set_booking_status(gen_random_uuid(), ''confirmed'')'),
  ('complete_booking(gen_random_uuid(), gen_random_uuid(), ''{}'', false)'),
  ('record_visit(gen_random_uuid(), gen_random_uuid(), gen_random_uuid(), 1)'),
  ('void_service_record(gen_random_uuid(), ''x'')'),
  ('set_order_status(gen_random_uuid(), ''preparing'')'),
  ('set_order_delivery_fee(gen_random_uuid(), 0)'),
  ('create_walk_in_customer(''xx'', ''07705555555'')'),
  ('set_customer_blocked(gen_random_uuid(), true)'),
  ('create_invitation(gen_random_uuid())'),
  ('issue_password_reset(gen_random_uuid())'),
  ('reject_password_reset(gen_random_uuid())'),
  ('resend_notification(gen_random_uuid())'),
  ('announce_offer(gen_random_uuid())'),
  ('delete_customer(gen_random_uuid(), ''x'')'),
  ('report_daily(current_date, current_date)'),
  ('report_top_products(current_date, current_date)'),
  ('report_top_services(current_date, current_date)'),
  ('dashboard_summary(current_date, current_date)'),
  ('list_staff()'),
  ('save_staff(''07702222222'', ''{bookings}'', true)'),
  ('remove_staff(gen_random_uuid())'),
  ('activity_log()'),
  ('propose_extra(gen_random_uuid(), ''xx'', 1)'),
  ('withdraw_extra(gen_random_uuid())'),
  ('set_comments_open(false)'),
  ('send_message(gen_random_uuid(), ''xx'', ''xx'', ''all'')'),
  ('preview_broadcast(''greeting'', ''{"to": "all"}'')'),
  ('send_broadcast(gen_random_uuid(), ''greeting'', ''xx'', ''xx'', ''{"to": "all"}'')'),
  ('list_broadcasts()'),
  ('save_customer_levels(''[]'')');
select throws_ok('select ' || call, 'P0001', 'forbidden', 'customer denied: ' || call)
from admin_calls;
-- Any new function must be listed above or here.
select tests.logout();
select set_eq($$
  select p.proname::text from pg_proc p
  where p.pronamespace = 'public'::regnamespace
    and has_function_privilege('authenticated', p.oid, 'execute')
    and p.proname not in (select split_part(call, '(', 1) from admin_calls)
$$, array['my_admin_status', 'search_products', 'get_available_slots',
  'create_booking', 'cancel_booking', 'delete_vehicle', 'quote_order',
  'create_order', 'cancel_order', 'redeem_invitation', 'request_password_reset',
  'delete_my_account', 'send_test_push', 'test_push_result', 'submit_review',
  'set_oil_reminder', 'my_sessions', 'end_my_sessions', 'get_next_slots',
  'get_reschedule_slots', 'reschedule_booking', 'answer_extra', 'add_comment',
  'delete_comment', 'get_comments', 'invitation_info', 'my_coupons',
  'use_referral_code'], 'every other callable function is meant for customers');

-- Administrators ----------------------------------------------------------------

select tests.login(tests.id('admin'), 'aal1');
select is(my_admin_status() - 'profile_id', '{"is_admin": true, "is_owner": true,
  "permissions": [], "second_factor_passed": false}'::jsonb);
select throws_ok('select dashboard_summary(current_date, current_date)',
  'P0001', 'forbidden', 'a password alone does not open the panel');
select is(tests.count_rows('orders'), 0::bigint,
  'a password alone does not show orders');

select tests.login(tests.id('admin'), 'aal2');
select is(tests.count_rows('orders'), 1::bigint, 'with two factors orders show');
select lives_ok($$update services set price = 45000
  where id = '50000000-0000-4000-8000-000000000001'$$);
select is((select after ->> 'price' from audit_logs
  where entity_type = 'services' and action = 'update'), '45000',
  'price changes are audited');

select tests.logout();
update admin_users set is_active = false;
select tests.login(tests.id('admin'), 'aal2');
select throws_ok('select dashboard_summary(current_date, current_date)',
  'P0001', 'forbidden', 'a deactivated administrator loses access at once');

select * from finish();
rollback;
