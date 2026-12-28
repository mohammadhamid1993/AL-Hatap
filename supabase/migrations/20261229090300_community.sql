-- Comments and likes that everyone sees, and customers' pictures.

-- Pictures ----------------------------------------------------------------------

-- Public files with random names, so an address says nothing about its owner.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('avatars', 'avatars', true, 1048576,
  array['image/jpeg', 'image/png', 'image/webp']);
create policy "avatars: add own" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'avatars' and owner_id = (select auth.uid())::text
    and name ~ '^[0-9a-f-]{36}\.(jpg|png|webp)$');
create policy "avatars: read own" on storage.objects
  for select to authenticated
  using (bucket_id = 'avatars' and owner_id = (select auth.uid())::text);
create policy "avatars: remove own" on storage.objects
  for delete to authenticated
  using (bucket_id = 'avatars' and owner_id = (select auth.uid())::text);

alter table public.profiles add avatar_path text
  check (avatar_path ~ '^[0-9a-f-]{36}\.(jpg|png|webp)$');
grant update (avatar_path) on public.profiles to authenticated;

-- Likes -------------------------------------------------------------------------

alter table public.products
  add likes_count integer not null default 0,
  add comments_count integer not null default 0,
  add comments_open boolean not null default true;
alter table public.services
  add likes_count integer not null default 0,
  add comments_count integer not null default 0,
  add comments_open boolean not null default true;
alter table public.app_settings add comments_enabled boolean not null default true;

-- Counters are not something an administrator changed.
create or replace function private.audit_row()
returns trigger language plpgsql security definer set search_path = '' as $$
declare
  v_before jsonb := case when tg_op <> 'INSERT' then to_jsonb(old) end;
  v_after jsonb := case when tg_op <> 'DELETE' then to_jsonb(new) end;
  v_quiet constant text[] := array['updated_at', 'likes_count', 'comments_count'];
begin
  if v_before - v_quiet is not distinct from v_after - v_quiet then
    return null;
  end if;
  perform private.audit(lower(tg_op), tg_table_name,
    coalesce(v_after, v_before) ->> 'id', v_before, v_after);
  return null;
end $$;

-- A liked product is a row in favorites. Services have their own table.
create table public.service_likes (
  profile_id uuid not null references public.profiles,
  service_id uuid not null references public.services on delete cascade,
  created_at timestamptz not null default now(),
  primary key (profile_id, service_id)
);
create index on public.service_likes (service_id);
alter table public.service_likes enable row level security;
grant select, insert (profile_id, service_id), delete
  on public.service_likes to authenticated;
create policy "own" on public.service_likes
  for all to authenticated
  using (profile_id = (select private.current_profile_id()))
  with check (profile_id = (select private.current_profile_id()));

create function private.count_product_likes()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  update public.products
  set likes_count = likes_count + case tg_op when 'INSERT' then 1 else -1 end
  where id = coalesce(new.product_id, old.product_id);
  return null;
end $$;
create trigger count_likes after insert or delete on public.favorites
  for each row execute function private.count_product_likes();
create function private.count_service_likes()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  update public.services
  set likes_count = likes_count + case tg_op when 'INSERT' then 1 else -1 end
  where id = coalesce(new.service_id, old.service_id);
  return null;
end $$;
create trigger count_likes after insert or delete on public.service_likes
  for each row execute function private.count_service_likes();
update public.products p set likes_count = n.n
from (select product_id, count(*) as n from public.favorites group by 1) n
where n.product_id = p.id;

-- Comments ----------------------------------------------------------------------

create table public.comments (
  id uuid primary key default gen_random_uuid(),
  product_id uuid references public.products on delete cascade,
  service_id uuid references public.services on delete cascade,
  -- Replies hang from a comment, never from another reply.
  parent_id uuid references public.comments on delete cascade,
  profile_id uuid not null references public.profiles,
  -- Written in the panel, shown under the centre's name.
  by_staff boolean not null default false,
  body text not null check (char_length(btrim(body)) between 1 and 500),
  -- Replies are read in the order they were written.
  created_at timestamptz not null default clock_timestamp(),
  check (num_nonnulls(product_id, service_id) = 1)
);
create index on public.comments (product_id, created_at desc) where parent_id is null;
create index on public.comments (service_id, created_at desc) where parent_id is null;
create index on public.comments (product_id);
create index on public.comments (service_id);
create index on public.comments (parent_id, created_at);
create index on public.comments (profile_id);
create index on public.comments (created_at desc);

create function private.count_comments()
returns trigger language plpgsql security definer set search_path = '' as $$
declare
  v_step integer := case tg_op when 'INSERT' then 1 else -1 end;
begin
  update public.products set comments_count = comments_count + v_step
  where id = coalesce(new.product_id, old.product_id);
  update public.services set comments_count = comments_count + v_step
  where id = coalesce(new.service_id, old.service_id);
  return null;
end $$;
create trigger count_comments after insert or delete on public.comments
  for each row execute function private.count_comments();

create function public.add_comment(
  p_body text, p_product_id uuid default null, p_service_id uuid default null,
  p_parent_id uuid default null
) returns uuid language plpgsql security definer set search_path = '' as $$
declare
  v_customer public.profiles := private.require_customer();
  -- Only a session of the panel has the second factor.
  v_staff boolean := private.can('comments');
  v_parent public.comments;
  v_open boolean;
  v_name record;
  v_id uuid;
begin
  if char_length(coalesce(btrim(p_body), '')) not between 1 and 500 then
    perform private.fail('invalid_value');
  end if;
  if p_parent_id is not null then
    select * into v_parent from public.comments where id = p_parent_id for share;
    if v_parent.id is null then perform private.fail('not_found'); end if;
    p_product_id := v_parent.product_id;
    p_service_id := v_parent.service_id;
  end if;
  select comments_open, name_ar as ar, coalesce(name_en, name_ar) as en into v_name
  from public.products where id = p_product_id and p_service_id is null
    and (is_active or v_staff)
  union all
  select comments_open, name_ar, coalesce(name_en, name_ar)
  from public.services where id = p_service_id and p_product_id is null
    and (is_active or v_staff);
  if not found then perform private.fail('not_found'); end if;
  v_open := v_name.comments_open
    and (select comments_enabled from public.app_settings);
  if not v_staff then
    if not v_open then perform private.fail('comments_closed'); end if;
    if (select count(*) from public.comments where profile_id = v_customer.id
      and created_at > now() - interval '1 hour') >= 20
    then
      perform private.fail('too_many_attempts');
    end if;
  end if;

  insert into public.comments
    (product_id, service_id, parent_id, profile_id, by_staff, body)
  values (p_product_id, p_service_id, coalesce(v_parent.parent_id, v_parent.id),
    v_customer.id, v_staff, btrim(p_body))
  returning id into v_id;

  -- A reply reaches whoever it answers, unless they answer themselves or
  -- answered from the panel.
  if v_parent.id is not null and not v_parent.by_staff
    and (v_staff or v_parent.profile_id <> v_customer.id)
  then
    perform private.notify(v_parent.profile_id,
      case when p_product_id is null then 'service_comment' else 'product_comment'
        end::public.notification_type,
      coalesce(p_product_id, p_service_id),
      'رد على تعليقك', 'A reply to your comment',
      concat(case when v_staff then 'مركز الحطاب' else v_customer.full_name end,
        ' · ', v_name.ar, ': ', left(btrim(p_body), 120)),
      concat(case when v_staff then 'AL-HATAP' else v_customer.full_name end,
        ' · ', v_name.en, ': ', left(btrim(p_body), 120)));
  end if;
  if not v_staff then
    perform private.tell_staff('comments', 'staff_comment', v_id,
      'تعليق جديد', 'New comment',
      concat(v_customer.full_name, ' · ', v_name.ar, ': ', left(btrim(p_body), 120)),
      concat(v_customer.full_name, ' · ', v_name.en, ': ', left(btrim(p_body), 120)));
  end if;
  return v_id;
end $$;

-- One's own, or anybody's from the panel. Replies go with it.
create function public.delete_comment(p_id uuid)
returns void language plpgsql security definer set search_path = '' as $$
declare
  v_staff boolean := private.can('comments');
  v_comment public.comments;
begin
  delete from public.comments where id = p_id
    and (v_staff or profile_id = private.current_profile_id())
  returning * into v_comment;
  if v_comment.id is null then perform private.fail('not_found'); end if;
  if v_staff then
    perform private.audit('delete_comment', 'comments', p_id::text,
      jsonb_build_object('body', v_comment.body, 'profile_id', v_comment.profile_id),
      jsonb_build_object('label', left(v_comment.body, 80)));
  end if;
end $$;

-- For one product or service, or for all when neither is given.
create function public.set_comments_open(
  p_open boolean, p_product_id uuid default null, p_service_id uuid default null
) returns void language plpgsql security definer set search_path = '' as $$
begin
  perform private.require_staff('comments', 'catalog');
  if p_open is null then perform private.fail('invalid_value'); end if;
  if p_product_id is not null then
    update public.products set comments_open = p_open where id = p_product_id;
  elsif p_service_id is not null then
    update public.services set comments_open = p_open where id = p_service_id;
  else
    update public.app_settings set comments_enabled = p_open;
  end if;
  if not found then perform private.fail('not_found'); end if;
end $$;

-- A page of comments, newest first, each with all its replies, oldest first.
-- Gives names and pictures and nothing else about the people.
create function public.get_comments(
  p_product_id uuid default null, p_service_id uuid default null,
  p_before timestamptz default null, p_limit integer default 20
) returns table (id uuid, parent_id uuid, author_name text, avatar_path text,
  by_staff boolean, is_mine boolean, body text, created_at timestamptz)
language sql stable security definer set search_path = '' as $$
  with page as (
    select c.id from public.comments c
    where c.parent_id is null
      and (c.product_id = p_product_id or c.service_id = p_service_id)
      and (p_before is null or c.created_at < p_before)
    order by c.created_at desc, c.id
    limit least(greatest(coalesce(p_limit, 20), 1), 50)
  )
  select c.id, c.parent_id,
    case when not c.by_staff then p.full_name end,
    case when not c.by_staff then p.avatar_path end,
    c.by_staff, coalesce(p.user_id = auth.uid(), false), c.body, c.created_at
  from public.comments c join public.profiles p on p.id = c.profile_id
  where c.id in (select page.id from page) or c.parent_id in (select page.id from page)
  order by (c.parent_id is not null), case when c.parent_id is null
    then -extract(epoch from c.created_at) else extract(epoch from c.created_at) end, c.id
$$;

alter table public.comments enable row level security;
-- Customers read through get_comments. The panel sees whose they are.
grant select on public.comments to authenticated;
create policy "staff read" on public.comments
  for select to authenticated using ((select private.can('comments')));
alter publication supabase_realtime add table public.comments;

create or replace function private.forget_profile()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  delete from public.oil_reminders where profile_id = new.id;
  delete from public.favorites where profile_id = new.id;
  delete from public.service_likes where profile_id = new.id;
  delete from public.comments where profile_id = new.id;
  update public.reviews set comment = null where profile_id = new.id;
  update public.profiles set avatar_path = null
  where id = new.id and avatar_path is not null;
  return null;
end $$;

grant execute on function
  public.get_comments(uuid, uuid, timestamptz, integer) to anon, authenticated;
grant execute on function
  public.add_comment(text, uuid, uuid, uuid), public.delete_comment(uuid),
  public.set_comments_open(boolean, uuid, uuid)
  to authenticated;
