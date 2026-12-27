-- Push notifications. Every notification gets a log row, which is also the
-- queue: the `push` Edge Function takes what is due and sends it to OneSignal.
--
-- The database wakes the function through two Vault secrets, set once per
-- project: `push_url` and `push_secret`. Without them rows wait and then expire,
-- and customers still see their notifications inside the app.

create extension if not exists pg_net with schema extensions;

alter table public.notification_logs
  add column tries smallint not null default 0,
  -- When to try sending next, then when to ask about delivery next.
  add column due_at timestamptz not null default now();
create index on public.notification_logs (due_at) where status in ('queued', 'accepted');

create function private.push_age_limit()
returns interval language sql immutable set search_path = '' as $$
  select interval '1 day'
$$;

create function private.wake_push()
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_url text;
  v_secret text;
begin
  select decrypted_secret into v_url from vault.decrypted_secrets where name = 'push_url';
  select decrypted_secret into v_secret from vault.decrypted_secrets where name = 'push_secret';
  if v_url is null or v_secret is null then return; end if;
  -- Sent in the background, once the transaction commits.
  perform net.http_post(
    url := v_url,
    headers := jsonb_build_object(
      'Content-Type', 'application/json', 'x-push-secret', v_secret),
    timeout_milliseconds := 60000);
exception when others then
  -- A push must never undo the booking or order it is about.
  raise warning 'wake_push: %', sqlerrm;
end $$;

create function private.queue_push()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.notification_logs (notification_id) select id from added;
  perform private.wake_push();
  return null;
end $$;
create trigger queue_push after insert on public.notifications
  referencing new table as added
  for each statement execute function private.queue_push();

-- Retries, and questions about delivery.
select cron.schedule('push', '* * * * *', $$
  select private.wake_push()
  where exists (select 1 from public.notification_logs
    where status in ('queued', 'accepted') and due_at <= now())
$$);

-- For the server only ---------------------------------------------------------

-- Takes up to p_limit pushes. Whoever takes one has five minutes to report;
-- after that it is offered again, with the same id so it cannot arrive twice.
create function public.claim_pushes(p_limit integer)
returns table (log_id uuid, user_id uuid, type public.notification_type,
  entity_id uuid, title_ar text, title_en text, body_ar text, body_en text)
language plpgsql security definer set search_path = '' as $$
begin
  update public.notification_logs l set status = 'failed', error_code = 'expired'
  where l.status = 'queued' and l.created_at < now() - private.push_age_limit();
  update public.notification_logs l set status = 'failed', error_code = 'no_account'
  from public.notifications n join public.profiles p on p.id = n.profile_id
  where l.status = 'queued' and n.id = l.notification_id and p.user_id is null;

  return query
  with taken as (
    select l.id from public.notification_logs l
    where l.status = 'queued' and l.due_at <= now()
    order by l.due_at limit p_limit for update skip locked
  ), claimed as (
    update public.notification_logs l
    set due_at = now() + interval '5 minutes', tries = l.tries + 1
    from taken where l.id = taken.id
    returning l.id, l.notification_id
  )
  select c.id, p.user_id, n.type, n.entity_id,
    n.title_ar, n.title_en, n.body_ar, n.body_en
  from claimed c
  join public.notifications n on n.id = c.notification_id
  join public.profiles p on p.id = n.profile_id;
end $$;

-- What OneSignal answered. Accepted is not delivered: that is asked later.
create function public.record_push(
  p_log_id uuid, p_onesignal_id text, p_error text, p_retry boolean
) returns void language sql security definer set search_path = '' as $$
  update public.notification_logs set
    status = case
      when p_onesignal_id is not null then 'accepted'
      when p_retry and tries < 5 then 'queued'
      else 'failed' end::public.push_status,
    onesignal_id = p_onesignal_id,
    error_code = left(p_error, 200),
    due_at = now() + case
      when p_onesignal_id is not null then interval '1 minute'
      -- 1, 2, 4 and 8 minutes.
      else interval '1 minute' * power(2, greatest(tries, 1) - 1) end
  where id = p_log_id and status = 'queued'
$$;

-- Accepted pushes whose delivery is worth asking about again.
create function public.pushes_to_check(p_limit integer)
returns setof text language sql security definer set search_path = '' as $$
  update public.notification_logs l set due_at = case
    when l.created_at < now() - private.push_age_limit() then 'infinity'
    -- Soon at first, then less and less often.
    else now() + greatest(interval '1 minute', now() - l.created_at) end
  where l.id in (
    select id from public.notification_logs
    where status = 'accepted' and due_at <= now()
    order by due_at limit p_limit for update skip locked)
  returning l.onesignal_id
$$;

-- Someone with two devices can report both ways. One delivery is enough.
create function public.record_push_delivery(
  p_onesignal_id text, p_delivered boolean, p_error text
) returns void language sql security definer set search_path = '' as $$
  update public.notification_logs set
    status = case when p_delivered then 'delivered' else 'failed' end::public.push_status,
    error_code = case when p_delivered then null else left(p_error, 200) end
  where onesignal_id = p_onesignal_id
    and (status = 'accepted' or (p_delivered and status = 'failed'))
$$;

-- An event OneSignal posted, handled once however often it is posted.
create function public.record_push_event(
  p_event_id text, p_onesignal_id text, p_delivered boolean, p_error text
) returns void language plpgsql security definer set search_path = '' as $$
begin
  insert into private.webhook_events (provider, event_id)
  values ('onesignal', p_event_id) on conflict do nothing;
  if found then
    perform public.record_push_delivery(p_onesignal_id, p_delivered, p_error);
  end if;
end $$;

revoke execute on function
  public.claim_pushes(integer),
  public.record_push(uuid, text, text, boolean),
  public.pushes_to_check(integer),
  public.record_push_delivery(text, boolean, text),
  public.record_push_event(text, text, boolean, text)
  from public, anon, authenticated;
grant execute on function
  public.claim_pushes(integer),
  public.record_push(uuid, text, text, boolean),
  public.pushes_to_check(integer),
  public.record_push_delivery(text, boolean, text),
  public.record_push_event(text, text, boolean, text)
  to service_role;

-- For the panel ---------------------------------------------------------------

create function public.resend_notification(p_notification_id uuid)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_last public.notification_logs;
begin
  perform private.require_admin();
  perform 1 from public.notifications where id = p_notification_id for update;
  if not found then perform private.fail('not_found'); end if;
  select * into v_last from public.notification_logs
  where notification_id = p_notification_id order by attempt desc limit 1;
  if v_last.status = 'queued' then perform private.fail('already_queued'); end if;
  insert into public.notification_logs (notification_id, attempt)
  values (p_notification_id, coalesce(v_last.attempt, 0) + 1);
  perform private.audit('resend_notification', 'notifications', p_notification_id::text);
  perform private.wake_push();
end $$;

-- Tells customers who agreed to hear about offers. Once per offer. Returns how
-- many were told.
create function public.announce_offer(p_banner_id uuid)
returns integer language plpgsql security definer set search_path = '' as $$
declare
  v_offer public.banners;
  v_count integer;
begin
  perform private.require_admin();
  select * into v_offer from public.banners where id = p_banner_id for update;
  if v_offer.id is null then perform private.fail('not_found'); end if;
  if not v_offer.is_active or v_offer.starts_at > now() or v_offer.ends_at <= now() then
    perform private.fail('offer_not_showing');
  end if;
  if exists (select 1 from public.notifications
    where type = 'offer' and entity_id = p_banner_id)
  then
    perform private.fail('already_announced');
  end if;
  insert into public.notifications
    (profile_id, type, entity_id, title_ar, title_en, body_ar, body_en)
  select id, 'offer', p_banner_id, 'عرض جديد', 'New offer',
    v_offer.title_ar, coalesce(v_offer.title_en, v_offer.title_ar)
  from public.profiles
  where user_id is not null and marketing_opt_in and not is_blocked;
  get diagnostics v_count = row_count;
  perform private.audit('announce_offer', 'banners', p_banner_id::text, null,
    jsonb_build_object('customers', v_count));
  return v_count;
end $$;
create index on public.notifications (entity_id) where type = 'offer';

grant execute on function
  public.resend_notification(uuid), public.announce_offer(uuid) to authenticated;
