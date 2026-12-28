begin;
\ir helpers.psql
select no_plan();
select tests.put('oil', '50000000-0000-4000-8000-000000000001');
select tests.put('check', '50000000-0000-4000-8000-000000000002');
select tests.put('car', 'a0000000-0000-4000-8000-000000000001');
select tests.put('filter', '90000000-0000-4000-8000-000000000001');
create function tests.told(p_profile text, p_type text) returns bigint
language sql security definer as $$
  select count(*) from public.notifications
  where profile_id = tests.id(p_profile) and type::text = p_type
$$;
select tests.put('admin_profile', id::text) from profiles where user_id = tests.id('admin');
select tests.put('clerk', tests.new_user('07704444444', 'Clerk')::text);
select tests.put('clerk_profile', id::text) from profiles where user_id = tests.id('clerk');

-- Staff -------------------------------------------------------------------------

select tests.login(tests.id('admin'), 'aal2');
select throws_ok($$select save_staff('07709999999', '{bookings}', true)$$,
  'P0001', 'no_account_with_phone');
select throws_ok($$select save_staff('07703333333', '{bookings}', true)$$,
  'P0001', 'is_owner', 'an owner cannot be limited');
select throws_ok($$select save_staff('07704444444', '{everything}', true)$$,
  '23514', null, 'only known permissions');
select save_staff('07704444444', '{bookings}', true);
select is((select count(*) from list_staff()), 2::bigint);

select tests.login(tests.id('clerk'), 'aal1');
select throws_ok($$select set_booking_status(gen_random_uuid(), 'confirmed')$$,
  'P0001', 'forbidden', 'staff need the second factor too');
select tests.login(tests.id('clerk'), 'aal2');
select throws_ok($$select set_booking_status(gen_random_uuid(), 'confirmed')$$,
  'P0001', 'not_found', 'a permission opens its functions');
select throws_ok(call, 'P0001', 'forbidden', 'clerk denied: ' || call) from (values
  ('select set_order_status(gen_random_uuid(), ''preparing'')'),
  ('select report_daily(current_date, current_date)'),
  ('select save_staff(''07702222222'', ''{bookings}'', true)'),
  ('select activity_log()'),
  ('select delete_customer(gen_random_uuid(), ''x'')'),
  ('select send_message(gen_random_uuid(), ''xx'', ''xx'', ''all'')')) t(call);
select is_empty($$update services set price = 1 returning 1$$,
  'clerk cannot change prices');
select is((select count(*) from audit_logs), 0::bigint, 'or read the log');
select is(dashboard_summary(current_date, current_date) -> 'revenue', 'null'::jsonb,
  'or see revenue');
select ok((select count(*) from profiles) >= 4, 'but sees whose bookings they are');

-- Being signed out or switched off works at once.
select tests.logout();
delete from auth.sessions where user_id = tests.id('clerk');
set local role authenticated;
select set_config('request.jwt.claims', json_build_object('sub', tests.id('clerk'),
  'role', 'authenticated', 'aal', 'aal2', 'session_id', gen_random_uuid())::text, true);
select throws_ok($$select set_booking_status(gen_random_uuid(), 'confirmed')$$,
  'P0001', 'forbidden', 'an ended session opens nothing');

-- New devices.
select tests.logout();
select is(tests.told('admin_profile', 'staff_security'), 1::bigint,
  'owners hear when staff first sign in');
insert into auth.sessions (id, user_id, user_agent)
values (gen_random_uuid(), tests.id('admin'), 'Mozilla/5.0 (Windows NT 10.0) Firefox/130.0');
insert into auth.sessions (id, user_id, user_agent)
values (gen_random_uuid(), tests.id('admin'), 'Mozilla/5.0 (Windows NT 10.0) Firefox/131.0');
insert into auth.sessions (id, user_id, user_agent)
values (gen_random_uuid(), tests.id('alice'), 'Mozilla/5.0 (Windows NT 10.0) Firefox/131.0');
select is(tests.told('admin_profile', 'staff_security'), 2::bigint,
  'a new device is told once, whatever its version');
select tests.login(tests.id('admin'), 'aal2');
select ok((select count(*) from my_sessions()) >= 3);
select end_my_sessions();
select is((select count(*) from my_sessions()), 1::bigint, 'all but this one are ended');
select ok((select is_current from my_sessions()));
select is((select count(*) from activity_log() where action = 'insert'
  and entity_type = 'admin_users' and actor_name = 'Admin'), 1::bigint,
  'the log names who did it');

-- Bookings ----------------------------------------------------------------------

select tests.login(tests.id('alice'));
select is((select min(s) from get_next_slots(array[tests.id('oil')], 3) s),
  (select s from get_next_slots(array[tests.id('oil')], 1) s), 'the nearest comes first');
select is((select count(*) from get_next_slots(array[tests.id('oil')], 3)), 3::bigint);
select tests.put('booking', create_booking(gen_random_uuid(), tests.id('car'),
  array[tests.id('oil')], tests.at(3, '10:00')) ->> 'id');
select is(tests.told('admin_profile', 'staff_booking'), 1::bigint, 'staff hear of a booking');
select is(tests.told('clerk_profile', 'staff_booking'), 1::bigint);
select is((select count(*) from notifications where for_staff), 0::bigint);

select ok(tests.at(3, '10:00') not in (select get_reschedule_slots(tests.id('booking'),
  (tests.at(3, '10:00') at time zone 'Asia/Baghdad')::date)), 'its own time is not offered');
select lives_ok($$select reschedule_booking(tests.id('booking'), tests.at(4, '11:00'))$$);
select is((select starts_at from bookings), tests.at(4, '11:00'));
select is(tests.told('admin_profile', 'staff_booking'), 2::bigint, 'or that it moved');
select throws_ok($$select reschedule_booking(tests.id('booking'), tests.at(4, '03:00'))$$,
  'P0001', 'slot_unavailable');
select tests.login(tests.id('bob'));
select throws_ok($$select reschedule_booking(tests.id('booking'), tests.at(5, '11:00'))$$,
  'P0001', 'not_found', 'nobody moves a booking of others');
select throws_ok($$select create_booking(gen_random_uuid(),
  'b0000000-0000-4000-8000-000000000001', array[tests.id('oil')], tests.at(4, '11:00'))$$,
  'P0001', 'slot_unavailable', 'the new time is taken');
select lives_ok($$select create_booking(gen_random_uuid(),
  'b0000000-0000-4000-8000-000000000001', array[tests.id('oil')], tests.at(3, '10:00'))$$,
  'and the old one is free');

select tests.login(tests.id('clerk'), 'aal2');
select set_booking_status(tests.id('booking'), 'confirmed');
select reschedule_booking(tests.id('booking'), tests.at(5, '09:00'));
select is((select status from bookings where id = tests.id('booking')), 'confirmed',
  'moved by the centre it stays approved');
select tests.put('extra', propose_extra(tests.id('booking'), 'تبديل بطانات', 30000)::text);
select tests.put('extra2', propose_extra(tests.id('booking'), 'حزام', 20000)::text);
select tests.put('extra3', propose_extra(tests.id('booking'), 'بطارية', 90000)::text);
select is(tests.told('alice_profile', 'extra'), 3::bigint);
select tests.login(tests.id('bob'));
select is((select count(*) from booking_extras), 0::bigint);
select throws_ok($$select answer_extra(tests.id('extra'), true)$$, 'P0001', 'not_found');
select tests.login(tests.id('alice'));
select answer_extra(tests.id('extra'), true);
select answer_extra(tests.id('extra2'), false);
select throws_ok($$select answer_extra(tests.id('extra'), false)$$,
  'P0001', 'already_answered', 'an answer is final');
select tests.login(tests.id('clerk'), 'aal2');
select set_booking_status(tests.id('booking'), 'in_progress');
select lives_ok(format('select complete_booking(gen_random_uuid(), %L, %L, false)',
  tests.id('booking'), (select jsonb_build_object(id, 40000) from booking_services
    where booking_id = tests.id('booking'))));
select results_eq($$select name_ar, amount_paid from service_records order by 2$$,
  $$values ('تبديل بطانات', 30000::bigint), ('زيت', 40000)$$,
  'only accepted extra work is recorded');
select is((select status::text from booking_extras where id = tests.id('extra3')),
  'withdrawn', 'open questions end with the booking');
select is((select visits from profiles where id = tests.id('alice_profile')), 1,
  'one day is one visit');

-- Likes and comments ------------------------------------------------------------

select tests.login(tests.id('alice'));
insert into favorites (profile_id, product_id)
values (tests.id('alice_profile'), tests.id('filter'));
insert into service_likes (profile_id, service_id)
values (tests.id('alice_profile'), tests.id('oil'));
select throws_ok(format('insert into service_likes (profile_id, service_id) values (%L, %L)',
  tests.id('bob_profile'), tests.id('oil')), '42501', null, 'nobody likes for others');
select is((select likes_count from products where id = tests.id('filter')), 1);
select is((select likes_count from services where id = tests.id('oil')), 1);
delete from service_likes;
select is((select likes_count from services where id = tests.id('oil')), 0);

select tests.put('comment', add_comment('  جيد  ', tests.id('filter'))::text);
select throws_ok($$select add_comment(' ', tests.id('filter'))$$, 'P0001', 'invalid_value');
select throws_ok($$select add_comment('x')$$, 'P0001', 'not_found');
select is(tests.told('admin_profile', 'staff_comment'), 1::bigint);
select is(tests.told('clerk_profile', 'staff_comment'), 0::bigint,
  'staff hear only of what is theirs');
select tests.login(tests.id('bob'));
select tests.put('reply', add_comment('صحيح', p_parent_id => tests.id('comment'))::text);
select is(tests.told('alice_profile', 'product_comment'), 1::bigint, 'a reply is told');
select throws_ok($$select delete_comment(tests.id('comment'))$$, 'P0001', 'not_found',
  'nobody deletes a comment of others');
select is((select count(*) from comments), 0::bigint, 'the table itself is closed');
select tests.login(tests.id('admin'), 'aal2');
select add_comment('شكراً لك', p_parent_id => tests.id('reply'));
select is(tests.told('bob_profile', 'product_comment'), 1::bigint);
select tests.guest();
select results_eq($$select author_name, by_staff, is_mine, body
    from get_comments(p_product_id => tests.id('filter'))$$,
  $$values ('Alice', false, false, 'جيد'), ('Bob', false, false, 'صحيح'),
    (null, true, false, 'شكراً لك')$$, 'guests read comments with their replies');
select is((select count(*) from get_comments()), 0::bigint);
select is((select comments_count from products where id = tests.id('filter')), 3);
select tests.login(tests.id('admin'), 'aal2');
select set_comments_open(false, tests.id('filter'));
select tests.login(tests.id('alice'));
select throws_ok($$select add_comment('x', tests.id('filter'))$$, 'P0001', 'comments_closed');
select lives_ok($$select add_comment('x', p_service_id => tests.id('oil'))$$);
select tests.login(tests.id('admin'), 'aal2');
select set_comments_open(false);
select tests.login(tests.id('alice'));
select throws_ok($$select add_comment('x', p_service_id => tests.id('oil'))$$,
  'P0001', 'comments_closed', 'or everywhere at once');
select tests.login(tests.id('admin'), 'aal2');
select set_comments_open(true);
select set_comments_open(true, tests.id('filter'));
select delete_comment(tests.id('comment'));
select is((select comments_count from products where id = tests.id('filter')), 0,
  'replies go with their comment');
select is((select count(*) from audit_logs where entity_type = 'products'
  and before ->> 'likes_count' <> after ->> 'likes_count'), 0::bigint,
  'counters are not logged');

-- Pictures ----------------------------------------------------------------------

select tests.login(tests.id('alice'));
select lives_ok($$update profiles
  set avatar_path = '11111111-1111-4111-8111-111111111111.jpg'$$);
select throws_ok($$update profiles set avatar_path = '../x'$$, '23514', null);
select throws_ok($$insert into storage.objects (bucket_id, name, owner_id)
  values ('avatars', '22222222-2222-4222-8222-222222222222.jpg', tests.id('bob')::text)$$,
  '42501', null, 'pictures are added in one''s own name');

-- Messages ----------------------------------------------------------------------

select tests.login(tests.id('admin'), 'aal2');
select tests.put('request', gen_random_uuid()::text);
select is(send_message(tests.id('request'), 'عطلة', 'المركز مغلق غداً', 'all'), 4);
select is(send_message(tests.id('request'), 'عطلة', 'المركز مغلق غداً', 'all'), 4);
select is(tests.told('bob_profile', 'message'), 1::bigint, 'sent once');
select is(send_message(gen_random_uuid(), 'عرض', 'خصم', 'offers'), 0,
  'offers go to those who agreed');
select is(send_message(gen_random_uuid(), 'مرحباً', 'سيارتك جاهزة', 'one',
  tests.id('bob_profile')), 1);
select throws_ok($$select send_message(gen_random_uuid(), 'xx', 'xx', 'one')$$,
  'P0001', 'invalid_value');

-- Invitation links --------------------------------------------------------------

select tests.put('walk_in', create_walk_in_customer('Walk In', '07708888888')::text);
select tests.put('code', create_invitation(tests.id('walk_in')) ->> 'code');
select tests.guest();
select is(invitation_info(current_setting('tests.code')), jsonb_build_object(
  'full_name', 'Walk In', 'phone', '+9647708888888', 'has_account', false));
select is(invitation_info('WRONGCODE1'), null);

-- Inviting friends --------------------------------------------------------------

select tests.logout();
select tests.put('friend', tests.new_user('07706666666', 'Friend')::text);
select tests.put('friend_profile', id::text) from profiles where user_id = tests.id('friend');
select tests.put('alice_code', referral_code) from profiles where id = tests.id('alice_profile');
select tests.put('friend_code', referral_code) from profiles where id = tests.id('friend_profile');
select tests.login(tests.id('friend'));
select is(use_referral_code(current_setting('tests.alice_code')) ->> 'error',
  'invalid_code', 'off until the centre sets an amount');
select tests.logout();
update app_settings set referral_amount = 5000;
select tests.login(tests.id('friend'));
select is(use_referral_code(current_setting('tests.friend_code')) ->> 'error',
  'invalid_code', 'not oneself');
select is(use_referral_code(lower(current_setting('tests.alice_code'))),
  '{"ok": true}'::jsonb);
select is(use_referral_code(current_setting('tests.alice_code')) ->> 'error',
  'already_invited');
select tests.login(tests.id('alice'));
select is(use_referral_code(current_setting('tests.friend_code')) ->> 'error',
  'not_a_new_customer');
select is((select count(*) from my_coupons()), 0::bigint, 'nothing before the first service');
select tests.login(tests.id('admin'), 'aal2');
select record_visit(gen_random_uuid(), tests.id('friend_profile'), tests.id('check'), 25000);
select record_visit(gen_random_uuid(), tests.id('friend_profile'), tests.id('check'), 25000);
select tests.login(tests.id('friend'));
select is((select count(*) from my_coupons()), 1::bigint, 'then a coupon for each, once');
select tests.login(tests.id('alice'));
select is((select amount from my_coupons()), 5000::bigint);
select tests.put('coupon', code) from my_coupons();
select is(quote_order(format('[{"product_id": "%s", "quantity": 1}]', tests.id('filter'))::jsonb,
  'pickup', null, current_setting('tests.coupon')) ->> 'total', '5000');
select tests.login(tests.id('bob'));
select throws_ok(format('select quote_order(%L, ''pickup'', null, %L)',
  format('[{"product_id": "%s", "quantity": 1}]', tests.id('filter')),
  current_setting('tests.coupon')), 'P0001', 'coupon_invalid', 'only its owner uses it');

-- Levels ------------------------------------------------------------------------

select tests.login(tests.id('admin'), 'aal2');
select throws_ok($$select save_customer_levels('[{"id": "silver", "min_visits": 9},
  {"id": "gold", "min_visits": 5}, {"id": "diamond", "min_visits": 20}]')$$,
  'P0001', 'invalid_levels', 'levels go up');
select save_customer_levels('[{"id": "silver", "min_visits": 5},
  {"id": "gold", "min_visits": 10, "perks_ar": "غسيل مجاني"},
  {"id": "diamond", "min_visits": 20}]');
select results_eq('select id, min_visits::integer, perks_ar from customer_levels order by 2',
  $$values ('silver', 5, null), ('gold', 10, 'غسيل مجاني'), ('diamond', 20, null)$$);

-- What goes with an account -----------------------------------------------------

select tests.login(tests.id('bob'));
select add_comment('سؤال', tests.id('filter'));
select cancel_booking(id) from bookings;
select is(tests.told('admin_profile', 'staff_booking') > 2, true);
select delete_my_account();
select tests.logout();
select is((select count(*) from comments where profile_id = tests.id('bob_profile')),
  0::bigint, 'comments go with the account');

select * from finish();
rollback;
