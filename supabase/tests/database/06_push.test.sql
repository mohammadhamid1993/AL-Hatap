begin;
\ir helpers.psql
select no_plan();

create function tests.log(p_attempt integer default 1) returns public.notification_logs
language sql security definer as $$
  select l from public.notification_logs l join public.notifications n
    on n.id = l.notification_id
  where n.profile_id = tests.id('alice_profile') and l.attempt = p_attempt
  order by l.created_at desc limit 1
$$;
select private.notify(tests.id('alice_profile'), 'booking', gen_random_uuid(),
  'ع', 'T', 'ن', 'B');
select is((tests.log()).status, 'queued', 'a notification waits to be pushed');

select is((select count(*) from claim_pushes(10)), 1::bigint);
select is((select count(*) from claim_pushes(10)), 0::bigint,
  'nobody else takes it meanwhile');
select record_push((tests.log()).id, null, 'http_503', true);
select is((tests.log()).status, 'queued', 'a passing failure is tried again');
select ok((tests.log()).due_at > now(), 'after a while');
update notification_logs set tries = 5;
select record_push((tests.log()).id, null, 'http_503', true);
select is((tests.log()).status, 'failed', 'but not for ever');

-- Sending again from the panel
select tests.put('note', (tests.log()).notification_id::text);
select tests.login(tests.id('alice'));
select throws_ok($$select resend_notification(tests.id('note'))$$, 'P0001', 'forbidden');
select tests.login(tests.id('admin'), 'aal2');
select lives_ok($$select resend_notification(tests.id('note'))$$);
select throws_ok($$select resend_notification(tests.id('note'))$$, 'P0001', 'already_queued');
select tests.logout();
select claim_pushes(10);
select record_push((tests.log(2)).id, 'one-signal-1', null, false);
select is((tests.log(2)).status, 'accepted', 'accepted is not delivered');

select is((select count(*) from pushes_to_check(10)), 0::bigint);
update notification_logs set due_at = now() where attempt = 2;
select is((select pushes_to_check(10)), 'one-signal-1');
select record_push_event('e1', 'one-signal-1', false, 'InvalidToken');
select is((tests.log(2)).status, 'failed');
select record_push_event('e2', 'one-signal-1', true, null);
select is((tests.log(2)).status, 'delivered', 'one device is enough');
select record_push_event('e3', 'one-signal-1', false, 'late');
select is((tests.log(2)).status, 'delivered');

-- Too old to be useful
select private.notify(tests.id('alice_profile'), 'loyalty', null, 'ع', 'T', 'ن', 'B');
update notification_logs set created_at = now() - interval '2 days'
where status = 'queued';
select is((select count(*) from claim_pushes(10)), 0::bigint);
select is((select count(*) from notification_logs where error_code = 'expired'), 1::bigint);

-- Offers reach only those who asked for them, once
insert into banners (id, title_ar, image_path, is_active)
values ('60000000-0000-4000-8000-000000000001', 'خصم', 'x', false);
update profiles set marketing_opt_in = true where id = tests.id('alice_profile');
select tests.login(tests.id('alice'));
select throws_ok($$select announce_offer('60000000-0000-4000-8000-000000000001')$$,
  'P0001', 'forbidden');
select tests.login(tests.id('admin'), 'aal2');
select throws_ok($$select announce_offer('60000000-0000-4000-8000-000000000001')$$,
  'P0001', 'offer_not_showing');
update banners set is_active = true;
select is(announce_offer('60000000-0000-4000-8000-000000000001'), 1);
select throws_ok($$select announce_offer('60000000-0000-4000-8000-000000000001')$$,
  'P0001', 'already_announced');

select * from finish();
rollback;
