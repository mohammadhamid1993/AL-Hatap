-- Settings, audit trail and notifications.

create table public.app_settings (
  id boolean primary key default true check (id),
  whatsapp_phone text check (whatsapp_phone ~ '^\+9647\d{9}$'),
  address_ar text check (char_length(address_ar) <= 200),
  address_en text check (char_length(address_en) <= 200),
  latitude numeric(9, 6) check (latitude between -90 and 90),
  longitude numeric(9, 6) check (longitude between -180 and 180),
  loyalty_required_count smallint not null default 9
    check (loyalty_required_count between 1 and 50),
  delivery_retention_days smallint not null default 7
    check (delivery_retention_days between 0 and 365),
  updated_at timestamptz not null default now()
);
insert into public.app_settings default values;

create table public.audit_logs (
  id bigint generated always as identity primary key,
  actor_id uuid,
  action text not null,
  entity_type text not null,
  entity_id text,
  before jsonb,
  after jsonb,
  created_at timestamptz not null default now()
);
create index on public.audit_logs (created_at desc);
create index on public.audit_logs (entity_type, entity_id);

create function private.audit(
  p_action text, p_entity_type text, p_entity_id text,
  p_before jsonb default null, p_after jsonb default null
) returns void language sql security definer set search_path = '' as $$
  insert into public.audit_logs
    (actor_id, action, entity_type, entity_id, before, after)
  values (auth.uid(), p_action, p_entity_type, p_entity_id, p_before, p_after)
$$;

-- For tables the panel edits directly.
create function private.audit_row()
returns trigger language plpgsql security definer set search_path = '' as $$
declare
  v_before jsonb := case when tg_op <> 'INSERT' then to_jsonb(old) end;
  v_after jsonb := case when tg_op <> 'DELETE' then to_jsonb(new) end;
begin
  if v_before - 'updated_at' is not distinct from v_after - 'updated_at' then
    return null;
  end if;
  perform private.audit(lower(tg_op), tg_table_name,
    coalesce(v_after, v_before) ->> 'id', v_before, v_after);
  return null;
end $$;

create table public.notifications (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null references public.profiles,
  type public.notification_type not null,
  title_ar text not null,
  title_en text not null,
  body_ar text not null,
  body_en text not null,
  entity_id uuid,
  read_at timestamptz,
  created_at timestamptz not null default now()
);
create index on public.notifications (profile_id, created_at desc);

create table public.notification_logs (
  id uuid primary key default gen_random_uuid(),
  notification_id uuid not null references public.notifications on delete cascade,
  attempt smallint not null default 1 check (attempt > 0),
  status public.push_status not null default 'queued',
  onesignal_id text unique,
  error_code text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (notification_id, attempt)
);
create index on public.notification_logs (status, created_at);

create table private.webhook_events (
  provider text not null,
  event_id text not null,
  received_at timestamptz not null default now(),
  primary key (provider, event_id)
);

create function private.notify(
  p_profile_id uuid, p_type public.notification_type, p_entity_id uuid,
  p_title_ar text, p_title_en text, p_body_ar text, p_body_en text
) returns void language sql security definer set search_path = '' as $$
  insert into public.notifications
    (profile_id, type, entity_id, title_ar, title_en, body_ar, body_en)
  -- People without an account have nowhere to read it.
  select id, p_type, p_entity_id, p_title_ar, p_title_en, p_body_ar, p_body_en
  from public.profiles where id = p_profile_id and user_id is not null
$$;

create trigger set_updated_at before update on public.app_settings
  for each row execute function private.set_updated_at();
create trigger set_updated_at before update on public.notification_logs
  for each row execute function private.set_updated_at();
create trigger audit_row after update on public.app_settings
  for each row execute function private.audit_row();
create trigger audit_row after insert or update or delete on public.admin_users
  for each row execute function private.audit_row();
create trigger audit_row after insert or update or delete on public.vehicle_makes
  for each row execute function private.audit_row();
create trigger audit_row after insert or update or delete on public.vehicle_models
  for each row execute function private.audit_row();

-- Access ----------------------------------------------------------------------

alter table public.app_settings enable row level security;
alter table public.audit_logs enable row level security;
alter table public.notifications enable row level security;
alter table public.notification_logs enable row level security;

grant select on public.app_settings to anon, authenticated;
grant update (whatsapp_phone, address_ar, address_en, latitude, longitude,
  loyalty_required_count, delivery_retention_days)
  on public.app_settings to authenticated;
create policy "everyone reads" on public.app_settings
  for select to anon, authenticated using (true);
create policy "admins update" on public.app_settings
  for update to authenticated
  using ((select private.is_admin())) with check ((select private.is_admin()));

grant select on public.audit_logs, public.notification_logs to authenticated;
create policy "admins read" on public.audit_logs
  for select to authenticated using ((select private.is_admin()));
create policy "admins read" on public.notification_logs
  for select to authenticated using ((select private.is_admin()));

grant select, update (read_at) on public.notifications to authenticated;
create policy "read own or admin" on public.notifications
  for select to authenticated
  using (profile_id = (select private.current_profile_id())
    or (select private.is_admin()));
create policy "mark own as read" on public.notifications
  for update to authenticated
  using (profile_id = (select private.current_profile_id()))
  with check (profile_id = (select private.current_profile_id()));
