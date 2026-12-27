begin;
\ir helpers.psql
select no_plan();
select tests.put('oil', '50000000-0000-4000-8000-000000000001');
select tests.put('check', '50000000-0000-4000-8000-000000000002');

create function tests.book(p_who text, p_at timestamptz, p_services uuid[] default null,
  p_request uuid default gen_random_uuid())
returns jsonb language sql as $$
  select create_booking(p_request, case p_who
    when 'alice' then 'a0000000-0000-4000-8000-000000000001'
    else 'b0000000-0000-4000-8000-000000000001' end::uuid,
    coalesce(p_services, array[tests.id('oil')]), p_at)
$$;
-- The reason a time is refused, or 'booked'.
create function tests.try_book(p_who text, p_at timestamptz, p_services uuid[] default null)
returns text language plpgsql as $$
declare v_detail text;
begin
  perform tests.book(p_who, p_at, p_services);
  return 'booked';
exception when sqlstate 'P0001' then
  get stacked diagnostics v_detail = pg_exception_detail;
  return coalesce(nullif(v_detail, '')::jsonb ->> 'reason', sqlerrm);
end $$;

select tests.login(tests.id('alice'));
select is((select count(*) from get_available_slots(tests.at(1, '00:00')::date + 1,
  array[tests.id('oil')])), 16::bigint, 'eight hours give sixteen half-hour slots');
select is((select count(*) from get_available_slots(tests.at(1, '00:00')::date + 1,
  array[tests.id('oil'), tests.id('check')])), 14::bigint,
  'a longer visit must also end before closing');

-- Refusals
select is(tests.try_book('alice', tests.at(2, '08:30')), 'closed', 'before opening');
select is(tests.try_book('alice', tests.at(2, '16:45')), 'closed', 'off the slot grid');
select is(tests.try_book('alice', tests.at(2, '16:30'), array[tests.id('check')]),
  'closed', 'would end after closing');
select is(tests.try_book('alice', tests.at(-1, '10:00')), 'too_soon', 'in the past');
select is(tests.try_book('alice', tests.at(31, '10:00')), 'too_far', 'too far ahead');
select is(tests.try_book('alice', tests.at(2, '10:00'),
  array[tests.id('oil'), tests.id('oil')]), 'service_unavailable', 'repeated service');
select is(tests.try_book('alice', tests.at(2, '10:00'), array[]::uuid[]),
  'service_unavailable', 'no services');
select is(tests.try_book('alice', null), 'closed', 'no time');

-- Capacity
select is(tests.try_book('alice', tests.at(2, '10:00'), array[tests.id('check')]),
  'booked', 'first booking, 10:00 to 11:00');
select tests.login(tests.id('bob'));
select is(tests.try_book('bob', tests.at(2, '10:00')), 'slot_full', 'same start');
select is(tests.try_book('bob', tests.at(2, '10:30')), 'slot_full', 'starts inside');
select is(tests.try_book('bob', tests.at(2, '09:30'), array[tests.id('check')]),
  'slot_full', 'ends inside');
select is(tests.try_book('bob', tests.at(2, '09:30')), 'booked', 'ends as it starts');
select is(tests.try_book('bob', tests.at(2, '11:00')), 'booked', 'starts as it ends');
select ok(not exists (select 1 from get_available_slots(
  tests.at(2, '12:00')::date, array[tests.id('oil')]) s
  where s in (tests.at(2, '10:00'), tests.at(2, '10:30'))),
  'taken times are not offered');

select tests.logout();
update booking_settings set capacity = 2;
select tests.login(tests.id('bob'));
select is(tests.try_book('bob', tests.at(2, '10:00')), 'booked', 'a second bay fits one more');
select is(tests.try_book('bob', tests.at(3, '10:00')), 'too_many_bookings',
  'one customer cannot fill the calendar');

-- Holidays, daily limit, split days
select tests.logout();
insert into holidays (starts_on, ends_on, name_ar)
values (tests.at(4, '12:00')::date, tests.at(4, '12:00')::date, 'عطلة');
update booking_settings set max_bookings_per_day = 4;
update business_hours set closes_at = '12:00';
insert into business_hours (weekday, opens_at, closes_at)
select d, '13:00', '24:00' from generate_series(0, 6) d;
select throws_ok($$insert into business_hours (weekday, opens_at, closes_at)
  values (0, '11:00', '14:00')$$, '23P01', null, 'periods of a day cannot overlap');
select tests.login(tests.id('alice'));
select is(tests.try_book('alice', tests.at(4, '10:00')), 'closed', 'holiday');
select is(tests.try_book('alice', tests.at(2, '14:00')), 'day_full', 'daily limit');
select is(tests.try_book('alice', tests.at(5, '11:30'), array[tests.id('check')]),
  'closed', 'cannot run through the break');
select is(tests.try_book('alice', tests.at(5, '23:30')), 'booked', 'may end at midnight');

-- Repeated requests
select tests.put('req', gen_random_uuid()::text);
select tests.put('first', tests.book('alice', tests.at(6, '10:00'), null, tests.id('req')) ->> 'id');
select is(tests.book('alice', tests.at(6, '10:00'), null, tests.id('req')) ->> 'id',
  tests.id('first')::text, 'a repeated request returns the first booking');
select is((select count(*) from bookings where starts_at = tests.at(6, '10:00')),
  1::bigint, 'and creates no second one');
select throws_ok(format('select tests.book(''alice'', tests.at(6, ''11:00''), null, %L)',
  tests.id('req')), 'P0001', 'request_id_reused', 'an id cannot be reused for another request');

-- Prices are kept, status moves in order
select tests.logout();
update services set price = 99000 where id = tests.id('oil');
select is((select price from booking_services where booking_id = tests.id('first')),
  40000::bigint, 'a later price change does not touch the booking');
select tests.login(tests.id('admin'), 'aal2');
select throws_ok(format('select set_booking_status(%L, ''in_progress'')', tests.id('first')),
  'P0001', 'invalid_transition', 'work cannot start before confirmation');
select throws_ok(format('select set_booking_status(%L, ''completed'')', tests.id('first')),
  'P0001', 'use_complete_booking', 'completion must record payment');
select lives_ok(format('select set_booking_status(%L, ''confirmed'')', tests.id('first')));
select tests.login(tests.id('alice'));
select is((select body_en from notifications where entity_id = tests.id('first')),
  format('Your booking %s is confirmed.',
    (select booking_number from bookings where id = tests.id('first'))),
  'the customer is told');

-- Cancelling
select throws_ok($$select delete_vehicle('a0000000-0000-4000-8000-000000000001')$$,
  'P0001', 'vehicle_has_bookings', 'a booked vehicle stays');
select lives_ok(format('select cancel_booking(%L)', tests.id('first')));
select tests.login(tests.id('bob'));
select is(tests.try_book('bob', tests.at(6, '10:00')), 'too_many_bookings');
select tests.logout();
update bookings set starts_at = now() + interval '90 minutes',
  ends_at = now() + interval '2 hours'
where profile_id = tests.id('alice_profile') and status = 'pending'
  and starts_at = tests.at(5, '23:30');
select tests.put('soon', (select id::text from bookings
  where starts_at = now() + interval '90 minutes'));
select tests.login(tests.id('alice'));
select throws_ok(format('select cancel_booking(%L)', tests.id('soon')),
  'P0001', 'too_late_to_cancel', 'not within two hours of the time');

-- Blocked customers
select tests.logout();
update profiles set is_blocked = true where id = tests.id('alice_profile');
select tests.login(tests.id('alice'));
select is(tests.try_book('alice', tests.at(7, '10:00')), 'account_blocked');

select * from finish();
rollback;
