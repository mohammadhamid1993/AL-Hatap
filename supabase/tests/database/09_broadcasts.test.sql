begin;
\ir helpers.psql
select no_plan();
select tests.put('oil', '50000000-0000-4000-8000-000000000001');
select tests.put('filter', '90000000-0000-4000-8000-000000000001');
create function tests.send(p_kind text, p_audience jsonb, p_entity uuid default null)
returns integer language sql as $$
  select send_broadcast(gen_random_uuid(), p_kind, 'عنوان', 'نص الإشعار', p_audience, p_entity)
$$;
create function tests.told(p_profile text) returns bigint
language sql security definer as $$
  select count(*) from public.notifications
  where profile_id = tests.id(p_profile) and broadcast_id is not null
$$;
-- Alice agreed to offers, owns a Toyota and came long ago; Bob did none of it.
select tests.put('make', make_id::text), tests.put('model', id::text)
from vehicle_models limit 1;
insert into vehicles (profile_id, make_id, model_id, year, plate_number)
values (tests.id('alice_profile'), tests.id('make'), tests.id('model'), 2020, '1');
update profiles set marketing_opt_in = true, visits = 9 where id = tests.id('alice_profile');
insert into service_records (profile_id, service_id, name_ar, amount_paid, performed_at)
values (tests.id('alice_profile'), tests.id('oil'), 'زيت', 1, now() - interval '100 days');
update profiles set visits = 9 where id = tests.id('alice_profile');
update profiles set visits = 0 where id = tests.id('bob_profile');

select tests.login(tests.id('alice'));
select throws_ok(call, 'P0001', 'forbidden', 'customer denied: ' || call) from (values
  ('select tests.send(''greeting'', ''{"to": "all"}'')'),
  ('select preview_broadcast(''greeting'', ''{"to": "all"}'')'),
  ('select list_broadcasts()')) t(call);
select throws_ok('select * from broadcasts', '42501', null, 'nor the table itself');

select tests.login(tests.id('admin'), 'aal2');
select is(preview_broadcast('greeting', '{"to": "all"}') -> 'not_agreed', '0',
  'a greeting needs no agreement');
select is((preview_broadcast('offer', '{"to": "all"}') ->> 'count')::int, 1,
  'offers go to those who agreed');
select ok((preview_broadcast('offer', '{"to": "all"}') ->> 'not_agreed')::int >= 1,
  'and the panel is told about the others');

-- Who belongs to what.
select is((preview_broadcast('greeting', jsonb_build_object('to', 'make', 'make_id',
  current_setting('tests.make'))) ->> 'count')::int, 1, 'by make of car');
select is((preview_broadcast('greeting', '{"to": "level", "level": "gold"}') ->> 'count')::int, 1);
select is((preview_broadcast('greeting', '{"to": "level", "level": "silver"}') ->> 'count')::int, 0,
  'gold customers are not silver ones');
select is((preview_broadcast('greeting', '{"to": "away", "days": 90}') ->> 'count')::int, 1);
select is((preview_broadcast('greeting', '{"to": "away", "days": 180}') ->> 'count')::int, 0);
select ok((preview_broadcast('greeting', '{"to": "new"}') ->> 'count')::int >= 1);

-- Sending.
select tests.put('request', gen_random_uuid()::text);
select is(send_broadcast(tests.id('request'), 'product', 'فلتر', 'وصل الفلتر',
  '{"to": "all"}', tests.id('filter')), 1);
select is(send_broadcast(tests.id('request'), 'product', 'فلتر', 'وصل الفلتر',
  '{"to": "all"}', tests.id('filter')), 1);
select is(tests.told('alice_profile'), 1::bigint, 'sent once');
select is(tests.told('bob_profile'), 0::bigint, 'not to those who did not agree');
select is(tests.send('service', jsonb_build_object('to', 'people', 'ids',
  jsonb_build_array(tests.id('bob_profile'))), tests.id('oil')), 1,
  'someone chosen by name is told in any case');
select results_eq($$select type::text, entity_id from notifications
  where profile_id = tests.id('bob_profile') and broadcast_id is not null$$,
  $$values ('service', tests.id('oil'))$$, 'and it opens the service');
select ok(exists (select 1 from notification_logs l join notifications n
  on n.id = l.notification_id where n.broadcast_id is not null), 'and is pushed');
select is((select count(*) from list_broadcasts()), 2::bigint);

select tests.login(tests.id('bob'));
update notifications set read_at = now();
select tests.login(tests.id('admin'), 'aal2');
select is((select read_count from list_broadcasts() where kind = 'service'), 1::bigint,
  'the panel sees how many read it');

-- Refused.
select throws_ok($$select tests.send('greeting', '{"to": "level", "level": "diamond"}')$$,
  'P0001', 'no_recipients');
select throws_ok($$select tests.send('product', '{"to": "all"}', gen_random_uuid())$$,
  'P0001', 'product_unavailable');
select throws_ok($$select tests.send('service', '{"to": "all"}', gen_random_uuid())$$,
  'P0001', 'service_unavailable');
select throws_ok($$select tests.send('offer', '{"to": "all"}', gen_random_uuid())$$,
  'P0001', 'offer_not_showing');
select throws_ok(format('select tests.send(''greeting'', %L)', audience),
  'P0001', 'invalid_value', 'refused: ' || audience) from (values
  ('{}'), ('{"to": "everyone"}'), ('{"to": "make"}'), ('{"to": "make", "make_id": "x"}'),
  ('{"to": "level", "level": "x"}'), ('{"to": "away"}'), ('{"to": "away", "days": -1}'),
  ('{"to": "people"}'), ('{"to": "people", "ids": []}'), ('{"to": "people", "ids": ["x"]}'),
  ('{"to": "people", "ids": "x"}')) t(audience);
select throws_ok($$select tests.send('greeting', null)$$, 'P0001', 'invalid_value');
select throws_ok($$select tests.send('product', '{"to": "all"}')$$, 'P0001', 'invalid_value');

select * from finish();
rollback;
