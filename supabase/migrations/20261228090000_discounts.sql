-- The price before a discount, shown crossed out. `price` stays what is paid.
alter table public.services add old_price bigint,
  add constraint services_old_price_check check (old_price > price);
alter table public.products add old_price bigint,
  add constraint products_old_price_check check (old_price > price);

grant insert (old_price), update (old_price) on public.products to authenticated;
