-- Administrators, customer records and their vehicles.

create table public.admin_users (
  user_id uuid primary key references auth.users on delete cascade,
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

-- Administrators must have passed two-factor sign-in (aal2).
create function private.is_admin()
returns boolean language sql stable security definer set search_path = '' as $$
  select coalesce(auth.jwt() ->> 'aal', '') = 'aal2' and exists (
    select 1 from public.admin_users where user_id = auth.uid() and is_active)
$$;

create function private.require_admin()
returns void language plpgsql stable security definer set search_path = '' as $$
begin
  if not private.is_admin() then perform private.fail('forbidden'); end if;
end $$;

-- The centre's record of a customer. user_id is null for people who only
-- visited in person.
create table public.profiles (
  id uuid primary key default gen_random_uuid(),
  user_id uuid unique references auth.users on delete set null,
  full_name text check (char_length(btrim(full_name)) between 2 and 80),
  phone text check (phone ~ '^\+9647\d{9}$'),
  marketing_opt_in boolean not null default false,
  is_blocked boolean not null default false,
  merged_into uuid references public.profiles,
  deleted_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint identity_until_deleted check (
    deleted_at is not null or (full_name is not null and phone is not null)),
  constraint merged_has_no_account check (merged_into is null or user_id is null)
);
create unique index profiles_account_phone on public.profiles (phone)
  where user_id is not null;
create unique index profiles_walk_in_phone on public.profiles (phone)
  where user_id is null and merged_into is null and deleted_at is null;
create index on public.profiles (merged_into);
create index on public.profiles (created_at desc);
create index profiles_name_search on public.profiles
  using gin (full_name extensions.gin_trgm_ops);

create function private.current_profile_id()
returns uuid language sql stable security definer set search_path = '' as $$
  select id from public.profiles where user_id = auth.uid()
$$;

-- The caller's record, for operations a blocked customer may not perform.
create function private.require_customer()
returns public.profiles language plpgsql stable security definer
set search_path = '' as $$
declare
  v_profile public.profiles;
begin
  select * into v_profile from public.profiles where user_id = auth.uid();
  if v_profile.id is null then perform private.fail('not_authenticated'); end if;
  if v_profile.is_blocked then perform private.fail('account_blocked'); end if;
  return v_profile;
end $$;

-- People sign in with a phone number. The apps turn it into the address Auth
-- requires, 07XXXXXXXXX@gmail.com, which nobody reads: see private.drop_email.
create function private.phone_from_login(p_email text)
returns text language sql immutable set search_path = '' as $$
  select private.normalize_phone((regexp_match(p_email, '^(07\d{9})@gmail\.com$'))[1])
$$;

-- Creates the customer record with the account.
create function private.handle_new_user()
returns trigger language plpgsql security definer set search_path = '' as $$
declare
  v_phone text := private.phone_from_login(new.email);
  v_name text := left(btrim(new.raw_user_meta_data ->> 'full_name'), 80);
begin
  if v_phone is null then perform private.fail('invalid_phone'); end if;
  -- Also rejects accounts Auth would create from a bare one-time-code request.
  if coalesce(char_length(v_name), 0) < 2 then perform private.fail('invalid_name'); end if;

  insert into public.profiles (user_id, phone, full_name)
  values (new.id, v_phone, v_name);
  return new;
end $$;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function private.handle_new_user();

-- Auth lets signed-in users change their own address. Here that would detach
-- the account from its phone, or point it at a mailbox that can reset it.
create function private.keep_login()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  perform private.fail('login_is_fixed');
  return null;
end $$;
create trigger keep_login before update on auth.users
  for each row when (old.email is distinct from new.email
    or coalesce(new.email_change, '') <> '')
  execute function private.keep_login();

-- Auth calls this instead of sending mail. The addresses are made up, so
-- nothing may ever leave for them, above all no recovery link.
create function private.drop_email(event jsonb)
returns jsonb language sql immutable set search_path = '' as $$
  select '{}'::jsonb
$$;
grant usage on schema private to supabase_auth_admin;
grant execute on function private.drop_email(jsonb) to supabase_auth_admin;

-- Lets the panel tell "not an administrator" from "needs the second factor".
create function public.my_admin_status()
returns jsonb language sql stable security definer set search_path = '' as $$
  select jsonb_build_object(
    'is_admin', exists (
      select 1 from public.admin_users where user_id = auth.uid() and is_active),
    'second_factor_passed', coalesce(auth.jwt() ->> 'aal', '') = 'aal2')
$$;

-- Vehicles --------------------------------------------------------------------

create table public.vehicle_makes (
  id uuid primary key default gen_random_uuid(),
  name_en text not null unique check (btrim(name_en) <> ''),
  name_ar text not null check (btrim(name_ar) <> ''),
  is_active boolean not null default true,
  created_at timestamptz not null default now()
);

create table public.vehicle_models (
  id uuid primary key default gen_random_uuid(),
  make_id uuid not null references public.vehicle_makes on delete cascade,
  name_en text not null check (btrim(name_en) <> ''),
  name_ar text not null check (btrim(name_ar) <> ''),
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  unique (make_id, name_en),
  unique (id, make_id)
);

create table public.vehicles (
  id uuid primary key default gen_random_uuid(),
  profile_id uuid not null default private.current_profile_id()
    references public.profiles,
  make_id uuid references public.vehicle_makes,
  model_id uuid,
  other_make text check (char_length(btrim(other_make)) between 1 and 40),
  other_model text check (char_length(btrim(other_model)) between 1 and 40),
  year smallint not null check (year >= 1950),
  plate_number text not null
    check (char_length(btrim(plate_number)) between 1 and 20),
  image_path text check (char_length(image_path) <= 300),
  deleted_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  foreign key (model_id, make_id) references public.vehicle_models (id, make_id),
  constraint one_make check (num_nonnulls(make_id, other_make) = 1),
  constraint one_model check (num_nonnulls(model_id, other_model) = 1),
  constraint listed_model_needs_listed_make
    check (model_id is null or make_id is not null)
);
create index on public.vehicles (profile_id);
create index on public.vehicles (make_id);
create index on public.vehicles (model_id, make_id);

create function private.check_vehicle()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if new.year > extract(year from private.today()) + 1 then
    perform private.fail('invalid_year');
  end if;
  if tg_op = 'INSERT' and (
    select count(*) from public.vehicles
    where profile_id = new.profile_id and deleted_at is null) >= 20
  then
    perform private.fail('too_many_vehicles');
  end if;
  return new;
end $$;
create trigger check_vehicle before insert or update of year on public.vehicles
  for each row execute function private.check_vehicle();

create trigger set_updated_at before update on public.profiles
  for each row execute function private.set_updated_at();
create trigger set_updated_at before update on public.vehicles
  for each row execute function private.set_updated_at();

-- Access ----------------------------------------------------------------------

alter table public.admin_users enable row level security;
alter table public.profiles enable row level security;
alter table public.vehicle_makes enable row level security;
alter table public.vehicle_models enable row level security;
alter table public.vehicles enable row level security;

grant execute on function
  private.is_admin(), private.current_profile_id()
  to anon, authenticated, service_role;
grant execute on function public.my_admin_status() to authenticated;

grant select on public.admin_users to authenticated;
create policy "admins read admins" on public.admin_users
  for select to authenticated using ((select private.is_admin()));

grant select, update (full_name, marketing_opt_in)
  on public.profiles to authenticated;
create policy "read own or admin" on public.profiles
  for select to authenticated
  using (user_id = (select auth.uid()) or (select private.is_admin()));
create policy "update own" on public.profiles
  for update to authenticated
  using (user_id = (select auth.uid()))
  with check (user_id = (select auth.uid()));

grant select on public.vehicle_makes, public.vehicle_models to anon, authenticated;
grant insert, update, delete on public.vehicle_makes, public.vehicle_models
  to authenticated;
create policy "read active or admin" on public.vehicle_makes
  for select to anon, authenticated
  using (is_active or (select private.is_admin()));
create policy "read active or admin" on public.vehicle_models
  for select to anon, authenticated
  using (is_active or (select private.is_admin()));
create policy "admins manage" on public.vehicle_makes
  for all to authenticated
  using ((select private.is_admin())) with check ((select private.is_admin()));
create policy "admins manage" on public.vehicle_models
  for all to authenticated
  using ((select private.is_admin())) with check ((select private.is_admin()));

grant select,
  insert (profile_id, make_id, model_id, other_make, other_model, year,
          plate_number, image_path),
  update (make_id, model_id, other_make, other_model, year, plate_number,
          image_path)
  on public.vehicles to authenticated;
create policy "read own or admin" on public.vehicles
  for select to authenticated
  using (profile_id = (select private.current_profile_id())
    or (select private.is_admin()));
create policy "add own or admin" on public.vehicles
  for insert to authenticated
  with check (profile_id = (select private.current_profile_id())
    or (select private.is_admin()));
create policy "update own" on public.vehicles
  for update to authenticated
  using (profile_id = (select private.current_profile_id()) and deleted_at is null)
  with check (profile_id = (select private.current_profile_id()));
