begin;
\ir helpers.psql
select no_plan();
select tests.put('oil', '50000000-0000-4000-8000-000000000001');
select tests.put('check', '50000000-0000-4000-8000-000000000002');

create function tests.visit(p_profile text, p_amount bigint default 40000,
  p_reward boolean default false, p_ignore boolean default false,
  p_request uuid default gen_random_uuid()) returns uuid language sql as $$
  select (record_visit(p_request, tests.id(p_profile), tests.id('oil'), p_amount,
    p_use_reward => p_reward, p_ignore_reward => p_ignore) ->> 'id')::uuid
$$;
create function tests.punches(p text) returns integer language sql as $$
  select punches from loyalty_accounts where profile_id = tests.id(p)
$$;
create function tests.rewards(p text, p_status reward_status) returns bigint language sql as $$
  select count(*) from loyalty_rewards where profile_id = tests.id(p) and status = p_status
$$;

select tests.login(tests.id('admin'), 'aal2');
select tests.visit('alice_profile') from generate_series(1, 8);
select is(tests.punches('alice_profile'), 8);
select is(tests.rewards('alice_profile', 'available'), 0::bigint, 'eight are not enough');
select throws_ok($$select tests.visit('alice_profile', 0, true)$$, 'P0001',
  'no_reward_available', 'no free change before nine');

-- Other work and free work do not count
select record_visit(gen_random_uuid(), tests.id('alice_profile'), tests.id('check'), 25000);
select tests.visit('alice_profile', 0);
select is(tests.punches('alice_profile'), 8, 'only paid oil changes count');

-- The ninth, sent twice
select tests.put('req', gen_random_uuid()::text);
select tests.put('ninth', tests.visit('alice_profile', p_request => tests.id('req'))::text);
select is(tests.visit('alice_profile', p_request => tests.id('req')), tests.id('ninth'),
  'a repeated request is the same visit');
select is(tests.rewards('alice_profile', 'available'), 1::bigint, 'nine earn one reward');
select is(tests.punches('alice_profile'), 0);
select tests.login(tests.id('alice'));
select is((select count(*) from notifications where type = 'loyalty'), 1::bigint,
  'the customer is told once');
select tests.login(tests.id('admin'), 'aal2');

-- Correcting the ninth takes the reward back, repeating it gives it again
select void_service_record(tests.id('ninth'), 'x');
select is(tests.rewards('alice_profile', 'available'), 0::bigint);
select is(tests.punches('alice_profile'), 8);
select throws_ok(format('select void_service_record(%L, ''x'')', tests.id('ninth')),
  'P0001', 'already_voided');
select tests.put('ninth', tests.visit('alice_profile')::text);
select is(tests.rewards('alice_profile', 'available'), 1::bigint);

-- Using it
select throws_ok($$select tests.visit('alice_profile')$$, 'P0001', 'reward_available',
  'the administrator is warned before charging');
select throws_ok($$select tests.visit('alice_profile', 40000, true)$$, 'P0001',
  'reward_must_be_free');
select tests.visit('alice_profile', 40000, false, true);
select is(tests.punches('alice_profile'), 1, 'a change paid anyway counts for the next round');
select tests.put('free', tests.visit('alice_profile', 0, true)::text);
select is(tests.rewards('alice_profile', 'redeemed'), 1::bigint);
select is(tests.punches('alice_profile'), 1, 'a free change adds no punch');
select throws_ok($$select tests.visit('alice_profile', 0, true)$$, 'P0001',
  'no_reward_available', 'a reward is used once');
select throws_ok(format('select void_service_record(%L, ''x'')', tests.id('ninth')),
  'P0001', 'reward_already_used', 'its visits are now fixed');
select void_service_record(tests.id('free'), 'x');
select is(tests.rewards('alice_profile', 'available'), 1::bigint,
  'undoing the free change returns the reward');

-- Through a booking
select tests.login(tests.id('alice'));
select throws_ok($$select create_booking(gen_random_uuid(),
    'a0000000-0000-4000-8000-000000000001', array[tests.id('check')],
    tests.at(2, '10:00'), true)$$, 'P0001', 'reward_not_applicable');
select tests.put('booking', create_booking(gen_random_uuid(),
  'a0000000-0000-4000-8000-000000000001', array[tests.id('oil'), tests.id('check')],
  tests.at(2, '10:00'), true) ->> 'id');
select throws_ok($$select create_booking(gen_random_uuid(),
    'a0000000-0000-4000-8000-000000000001', array[tests.id('oil')],
    tests.at(3, '10:00'), true)$$, 'P0001', 'no_reward_available',
  'one reward cannot be promised to two bookings');
select tests.login(tests.id('admin'), 'aal2');
select set_booking_status(tests.id('booking'), 'confirmed');
select set_booking_status(tests.id('booking'), 'in_progress');
select throws_ok(format('select complete_booking(gen_random_uuid(), %L, ''{}'', true)',
  tests.id('booking')), 'P0001', 'invalid_amount', 'every service needs an amount');
select complete_booking(gen_random_uuid(), tests.id('booking'), (
  select jsonb_object_agg(id, case when counts_for_loyalty then 0 else 30000 end)
  from booking_services where booking_id = tests.id('booking')), true);
select is((select status from bookings where id = tests.id('booking')), 'completed');
select is(tests.rewards('alice_profile', 'redeemed'), 1::bigint);
select is((select array_agg(amount_paid order by amount_paid) from service_records r
  join booking_services b on b.id = r.booking_service_id
  where b.booking_id = tests.id('booking')), array[0, 30000]::bigint[],
  'both services are in the history with what was paid');
select is((select services_revenue from report_daily(
  (now() at time zone 'Asia/Baghdad')::date, (now() at time zone 'Asia/Baghdad')::date)),
  -- 8 + 1 corrected + 1 paid anyway, the check, and the booking
  (10 * 40000 + 25000 + 30000)::bigint, 'voided visits are not revenue');

select * from finish();
rollback;
