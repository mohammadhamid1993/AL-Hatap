-- Services, products, vehicle compatibility and banners.

create table public.service_categories (
  id uuid primary key default gen_random_uuid(),
  code text not null unique check (code ~ '^[a-z0-9_]+$'),
  name_ar text not null check (btrim(name_ar) <> ''),
  name_en text,
  sort_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table public.services (
  id uuid primary key default gen_random_uuid(),
  category_id uuid not null references public.service_categories,
  name_ar text not null check (btrim(name_ar) <> ''),
  name_en text,
  description_ar text not null default '',
  description_en text,
  price bigint not null check (price >= 0),
  price_is_starting boolean not null default false,
  duration_minutes smallint not null check (duration_minutes between 5 and 1440),
  counts_for_loyalty boolean not null default false,
  is_bookable boolean not null default true,
  is_active boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index on public.services (category_id, sort_order) where is_active;
create index on public.services (category_id);

create table public.service_images (
  id uuid primary key default gen_random_uuid(),
  service_id uuid not null references public.services on delete cascade,
  storage_path text not null check (btrim(storage_path) <> ''),
  sort_order integer not null default 0,
  created_at timestamptz not null default now()
);
create index on public.service_images (service_id, sort_order);

create table public.product_categories (
  id uuid primary key default gen_random_uuid(),
  name_ar text not null check (btrim(name_ar) <> ''),
  name_en text,
  sort_order integer not null default 0,
  is_active boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- [{"label_ar": "...", "value_ar": "...", "label_en"?: "...", "value_en"?: "..."}]
create function private.valid_specs(p_specs jsonb)
returns boolean language sql immutable set search_path = '' as $$
  select case when jsonb_typeof(p_specs) <> 'array' then false else
    jsonb_array_length(p_specs) <= 50 and not exists (
      select 1 from jsonb_array_elements(p_specs) s
      where jsonb_typeof(s) <> 'object'
        or coalesce(btrim(s ->> 'label_ar'), '') = ''
        or coalesce(btrim(s ->> 'value_ar'), '') = '')
  end
$$;
grant execute on function private.valid_specs(jsonb) to authenticated, service_role;

create table public.products (
  id uuid primary key default gen_random_uuid(),
  category_id uuid not null references public.product_categories,
  name_ar text not null check (btrim(name_ar) <> ''),
  name_en text,
  description_ar text not null default '',
  description_en text,
  price bigint not null check (price >= 0),
  specs jsonb not null default '[]' check (private.valid_specs(specs)),
  fits_all_vehicles boolean not null default false,
  is_featured boolean not null default false,
  is_active boolean not null default true,
  -- Kept in step with inventory by a trigger. Customers see this, never counts.
  is_in_stock boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index on public.products (category_id);
create index on public.products (created_at desc) where is_active;
create index on public.products (created_at desc) where is_active and is_featured;
create index products_name_ar_search on public.products
  using gin (name_ar extensions.gin_trgm_ops);
create index products_name_en_search on public.products
  using gin (name_en extensions.gin_trgm_ops);

create table public.product_images (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products on delete cascade,
  storage_path text not null check (btrim(storage_path) <> ''),
  sort_order integer not null default 0,
  created_at timestamptz not null default now()
);
create index on public.product_images (product_id, sort_order);

-- A null model or year bound means "any".
create table public.product_vehicle_compatibility (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products on delete cascade,
  make_id uuid not null references public.vehicle_makes,
  model_id uuid,
  year_from smallint check (year_from >= 1950),
  year_to smallint check (year_to >= 1950),
  created_at timestamptz not null default now(),
  foreign key (model_id, make_id) references public.vehicle_models (id, make_id),
  check (year_from <= year_to),
  unique nulls not distinct (product_id, make_id, model_id, year_from, year_to)
);
create index on public.product_vehicle_compatibility (make_id, model_id);
create index on public.product_vehicle_compatibility (model_id);

create table public.banners (
  id uuid primary key default gen_random_uuid(),
  title_ar text not null check (btrim(title_ar) <> ''),
  title_en text,
  image_path text not null check (btrim(image_path) <> ''),
  starts_at timestamptz not null default now(),
  ends_at timestamptz,
  product_id uuid references public.products on delete cascade,
  service_id uuid references public.services on delete cascade,
  is_active boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (ends_at > starts_at),
  check (num_nonnulls(product_id, service_id) <= 1)
);
create index on public.banners (product_id);
create index on public.banners (service_id);

create function private.escape_like(p_text text)
returns text language sql immutable set search_path = '' as $$
  select regexp_replace(p_text, '([\\%_])', '\\\1', 'g')
$$;

-- Runs with the caller's rights, so row policies decide what is visible.
create function public.search_products(
  p_query text default null,
  p_category_id uuid default null,
  p_make_id uuid default null,
  p_model_id uuid default null,
  p_year smallint default null
) returns setof public.products language sql stable set search_path = '' as $$
  select p.* from public.products p
  where (p_category_id is null or p.category_id = p_category_id)
    and (coalesce(btrim(p_query), '') = ''
      or p.name_ar ilike '%' || private.escape_like(btrim(p_query)) || '%'
      or p.name_en ilike '%' || private.escape_like(btrim(p_query)) || '%')
    and (p_make_id is null or p.fits_all_vehicles or exists (
      select 1 from public.product_vehicle_compatibility c
      where c.product_id = p.id
        and c.make_id = p_make_id
        and (c.model_id is null or c.model_id = p_model_id)
        and (c.year_from is null or p_year >= c.year_from)
        and (c.year_to is null or p_year <= c.year_to)))
$$;

grant execute on function private.escape_like(text)
  to anon, authenticated, service_role;
grant execute on function
  public.search_products(text, uuid, uuid, uuid, smallint) to anon, authenticated;

do $$
declare t text;
begin
  foreach t in array array['service_categories', 'services',
    'product_categories', 'products', 'banners']
  loop
    execute format('create trigger set_updated_at before update on public.%I
      for each row execute function private.set_updated_at()', t);
  end loop;

  -- The panel edits these tables directly: administrators only, always audited.
  foreach t in array array['service_categories', 'services', 'service_images',
    'product_categories', 'products', 'product_images',
    'product_vehicle_compatibility', 'banners']
  loop
    execute format('create trigger audit_row after insert or update or delete
      on public.%I for each row execute function private.audit_row()', t);
    execute format('alter table public.%I enable row level security', t);
    execute format('grant select on public.%I to anon, authenticated', t);
    execute format('create policy "admins manage" on public.%I
      for all to authenticated using ((select private.is_admin()))
      with check ((select private.is_admin()))', t);
    if t <> 'products' then
      execute format('grant insert, update, delete on public.%I to authenticated', t);
    end if;
  end loop;
end $$;

-- Every column except is_in_stock.
grant insert (id, category_id, name_ar, name_en, description_ar, description_en,
    price, specs, fits_all_vehicles, is_featured, is_active),
  update (category_id, name_ar, name_en, description_ar, description_en,
    price, specs, fits_all_vehicles, is_featured, is_active),
  delete
  on public.products to authenticated;

create policy "read active" on public.service_categories
  for select to anon, authenticated using (is_active);
create policy "read active" on public.services
  for select to anon, authenticated using (is_active);
create policy "read active" on public.product_categories
  for select to anon, authenticated using (is_active);
create policy "read active" on public.products
  for select to anon, authenticated using (is_active);
create policy "read current" on public.banners
  for select to anon, authenticated
  using (is_active and starts_at <= now() and (ends_at is null or ends_at > now()));
create policy "read with service" on public.service_images
  for select to anon, authenticated using (
    exists (select 1 from public.services s where s.id = service_id));
create policy "read with product" on public.product_images
  for select to anon, authenticated using (
    exists (select 1 from public.products p where p.id = product_id));
create policy "read with product" on public.product_vehicle_compatibility
  for select to anon, authenticated using (
    exists (select 1 from public.products p where p.id = product_id));
