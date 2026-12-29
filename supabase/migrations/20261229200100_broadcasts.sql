-- Notifications the centre writes itself: a greeting, or something about an
-- offer, a product or a service, to everyone or to one kind of customer.

create table public.broadcasts (
  id uuid primary key default gen_random_uuid(),
  kind text not null check (kind in ('greeting', 'offer', 'product', 'service')),
  title text not null check (char_length(title) between 2 and 80),
  body text not null check (char_length(body) between 2 and 500),
  -- What it opens. Kept when that is deleted later.
  entity_id uuid,
  -- As given to send_broadcast: {"to": "make", "make_id": "…"}
  audience jsonb not null,
  recipients integer not null check (recipients > 0),
  created_by uuid,
  created_at timestamptz not null default now(),
  check ((kind = 'greeting') = (entity_id is null))
);
create index on public.broadcasts (created_at desc);
alter table public.broadcasts enable row level security;

alter table public.notifications add broadcast_id uuid references public.broadcasts;
create index on public.notifications (broadcast_id) where broadcast_id is not null;

create function private.check_audience(p_audience jsonb)
returns void language plpgsql immutable set search_path = '' as $$
begin
  if not coalesce(case p_audience ->> 'to'
    when 'all' then true
    when 'new' then true
    when 'make' then pg_input_is_valid(p_audience ->> 'make_id', 'uuid')
    when 'level' then p_audience ->> 'level' in ('silver', 'gold', 'diamond')
    when 'away' then p_audience ->> 'days' ~ '^[1-9]\d{0,3}$'
    -- Chosen by name, so only a few.
    when 'people' then case when jsonb_typeof(p_audience -> 'ids') = 'array' then
      jsonb_array_length(p_audience -> 'ids') between 1 and 20
      and not exists (select 1 from jsonb_array_elements_text(p_audience -> 'ids') id
        where id is null or not pg_input_is_valid(id, 'uuid')) end
  end, false) then
    perform private.fail('invalid_value');
  end if;
end $$;

-- Everyone in p_audience who can be told. `agrees` is false for those who did
-- not agree to hear about offers, when that is what it is. People chosen by
-- name are told in any case: that is a message to them, not advertising.
create function private.audience(p_kind text, p_audience jsonb)
returns table (profile_id uuid, agrees boolean)
language sql stable security definer set search_path = '' as $$
  select p.id, p_kind = 'greeting' or p_audience ->> 'to' = 'people' or p.marketing_opt_in
  from public.profiles p
  where p.user_id is not null and not p.is_blocked and case p_audience ->> 'to'
    when 'all' then true
    when 'new' then p.visits = 0
    when 'make' then exists (select 1 from public.vehicles v
      where v.profile_id = p.id and v.deleted_at is null
        and v.make_id = (p_audience ->> 'make_id')::uuid)
    -- Only those on this level now, not above it.
    when 'level' then p_audience ->> 'level' = (select l.id from public.customer_levels l
      where l.min_visits <= p.visits order by l.min_visits desc limit 1)
    when 'away' then p.visits > 0 and not exists (select 1 from public.service_records s
      where s.profile_id = p.id and s.voided_at is null
        and s.performed_at > now() - make_interval(days => (p_audience ->> 'days')::integer))
    when 'people' then p_audience -> 'ids' ? p.id::text
  end
$$;

-- How many would be told, and how many of the audience would not be because
-- they did not agree to hear about offers.
create function public.preview_broadcast(p_kind text, p_audience jsonb)
returns jsonb language plpgsql stable security definer set search_path = '' as $$
begin
  perform private.require_staff('offers');
  perform private.check_audience(p_audience);
  return (select jsonb_build_object('count', count(*) filter (where agrees),
    'not_agreed', count(*) filter (where not agrees))
    from private.audience(p_kind, p_audience));
end $$;

-- Returns how many were told.
create function public.send_broadcast(
  p_request_id uuid, p_kind text, p_title text, p_body text, p_audience jsonb,
  p_entity_id uuid default null
) returns integer language plpgsql security definer set search_path = '' as $$
declare
  v_done jsonb;
  v_title text := btrim(p_title);
  v_body text := btrim(p_body);
  v_id uuid := gen_random_uuid();
  v_people uuid[];
  v_count integer;
begin
  perform private.require_staff('offers');
  v_done := private.begin_request(p_request_id, 'send_broadcast',
    jsonb_build_array(p_kind, p_title, p_body, p_audience, p_entity_id));
  if v_done is not null then return (v_done ->> 'count')::integer; end if;
  if p_kind is null or p_kind not in ('greeting', 'offer', 'product', 'service')
    or char_length(coalesce(v_title, '')) not between 2 and 80
    or char_length(coalesce(v_body, '')) not between 2 and 500
    or (p_kind = 'greeting') <> (p_entity_id is null)
  then
    perform private.fail('invalid_value');
  end if;
  perform private.check_audience(p_audience);
  -- Nobody should tap it and find nothing.
  if p_kind = 'offer' and not exists (select 1 from public.banners where id = p_entity_id
    and is_active and starts_at <= now() and (ends_at is null or ends_at > now()))
  then
    perform private.fail('offer_not_showing');
  elsif p_kind = 'product' and not exists (select 1 from public.products
    where id = p_entity_id and is_active)
  then
    perform private.fail('product_unavailable');
  elsif p_kind = 'service' and not exists (select 1 from public.services
    where id = p_entity_id and is_active)
  then
    perform private.fail('service_unavailable');
  end if;

  select array_agg(profile_id) into v_people
  from private.audience(p_kind, p_audience) where agrees;
  v_count := coalesce(cardinality(v_people), 0);
  if v_count = 0 then perform private.fail('no_recipients'); end if;
  insert into public.broadcasts
    (id, kind, title, body, entity_id, audience, recipients, created_by)
  values (v_id, p_kind, v_title, v_body, p_entity_id, p_audience, v_count, auth.uid());
  insert into public.notifications
    (profile_id, type, entity_id, title_ar, title_en, body_ar, body_en, broadcast_id)
  select person, (case p_kind when 'greeting' then 'message' else p_kind end)
      ::public.notification_type,
    p_entity_id, v_title, v_title, v_body, v_body, v_id
  from unnest(v_people) person;
  perform private.audit('send_broadcast', 'notifications', v_id::text, null,
    jsonb_build_object('label', v_title, 'kind', p_kind, 'audience', p_audience,
      'customers', v_count));
  perform private.finish_request(p_request_id, jsonb_build_object('count', v_count));
  return v_count;
end $$;

-- What was sent, newest first, and how many have seen it in the app.
create function public.list_broadcasts()
returns table (id uuid, kind text, title text, body text, audience jsonb,
  recipients integer, read_count bigint, created_at timestamptz)
language plpgsql stable security definer set search_path = '' as $$
begin
  perform private.require_staff('offers');
  return query
    select b.id, b.kind, b.title, b.body, b.audience, b.recipients,
      (select count(*) from public.notifications n
        where n.broadcast_id = b.id and n.read_at is not null),
      b.created_at
    from public.broadcasts b order by b.created_at desc limit 50;
end $$;

grant execute on function public.preview_broadcast(text, jsonb),
  public.send_broadcast(uuid, text, text, text, jsonb, uuid), public.list_broadcasts()
  to authenticated;
