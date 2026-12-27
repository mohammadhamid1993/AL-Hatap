-- Stock levels and their append-only history.

create table public.inventory (
  product_id uuid primary key references public.products on delete cascade,
  quantity integer not null default 0 check (quantity >= 0),
  low_stock_threshold integer not null default 3 check (low_stock_threshold >= 0),
  updated_at timestamptz not null default now()
);

create table public.inventory_movements (
  id bigint generated always as identity primary key,
  product_id uuid not null references public.inventory on delete cascade,
  delta integer not null check (delta <> 0),
  quantity_after integer not null check (quantity_after >= 0),
  reason public.stock_reason not null,
  order_item_id uuid,
  note text check (char_length(note) <= 300),
  created_by uuid,
  created_at timestamptz not null default now(),
  -- An order line is deducted once and returned once.
  unique (order_item_id, reason),
  check ((order_item_id is not null)
    = (reason in ('order_confirmed', 'order_cancelled')))
);
create index on public.inventory_movements (product_id, created_at desc);

create function private.create_inventory()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  insert into public.inventory (product_id) values (new.id);
  return null;
end $$;
create trigger create_inventory after insert on public.products
  for each row execute function private.create_inventory();

create function private.sync_in_stock()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  update public.products set is_in_stock = new.quantity > 0
  where id = new.product_id and is_in_stock <> (new.quantity > 0);
  return null;
end $$;
create trigger sync_in_stock after update of quantity on public.inventory
  for each row execute function private.sync_in_stock();
create trigger set_updated_at before update on public.inventory
  for each row execute function private.set_updated_at();

-- The only way stock changes. Returns the new quantity, or null when there is
-- not enough; the row lock taken by UPDATE serialises concurrent changes.
create function private.move_stock(
  p_product_id uuid, p_delta integer, p_reason public.stock_reason,
  p_order_item_id uuid default null, p_note text default null
) returns integer language plpgsql set search_path = '' as $$
declare
  v_after integer;
begin
  update public.inventory set quantity = quantity + p_delta
  where product_id = p_product_id and quantity + p_delta >= 0
  returning quantity into v_after;
  if v_after is null then return null; end if;

  insert into public.inventory_movements
    (product_id, delta, quantity_after, reason, order_item_id, note, created_by)
  values
    (p_product_id, p_delta, v_after, p_reason, p_order_item_id, p_note, auth.uid());
  return v_after;
end $$;

create function public.adjust_inventory(
  p_request_id uuid, p_product_id uuid, p_delta integer,
  p_reason public.stock_reason, p_note text default null
) returns jsonb language plpgsql security definer set search_path = '' as $$
declare
  v_done jsonb;
  v_after integer;
begin
  perform private.require_admin();
  v_done := private.begin_request(p_request_id, 'adjust_inventory',
    jsonb_build_array(p_product_id, p_delta, p_reason, p_note));
  if v_done is not null then return v_done; end if;

  if p_reason is null or p_reason not in ('initial', 'restock', 'adjustment') then
    perform private.fail('invalid_reason');
  end if;
  if coalesce(p_delta, 0) = 0 or (p_reason <> 'adjustment' and p_delta < 0) then
    perform private.fail('invalid_quantity');
  end if;
  if not exists (select 1 from public.inventory where product_id = p_product_id) then
    perform private.fail('not_found');
  end if;

  v_after := private.move_stock(p_product_id, p_delta, p_reason, null, p_note);
  if v_after is null then perform private.fail('insufficient_stock'); end if;
  return private.finish_request(p_request_id, jsonb_build_object('quantity', v_after));
end $$;

alter table public.inventory enable row level security;
alter table public.inventory_movements enable row level security;
grant select, update (low_stock_threshold) on public.inventory to authenticated;
grant select on public.inventory_movements to authenticated;
create policy "admins read" on public.inventory
  for select to authenticated using ((select private.is_admin()));
create policy "admins set threshold" on public.inventory
  for update to authenticated
  using ((select private.is_admin())) with check ((select private.is_admin()));
create policy "admins read" on public.inventory_movements
  for select to authenticated using ((select private.is_admin()));
grant execute on function
  public.adjust_inventory(uuid, uuid, integer, public.stock_reason, text)
  to authenticated;
