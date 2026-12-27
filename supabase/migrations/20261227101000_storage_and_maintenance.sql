-- File buckets and the nightly clean-up.

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values
  ('catalog', 'catalog', true, 5242880,
    array['image/jpeg', 'image/png', 'image/webp']),
  ('vehicles', 'vehicles', false, 5242880,
    array['image/jpeg', 'image/png', 'image/webp']);

-- Public files are served without a policy; this one is for the panel.
create policy "catalog: admins manage" on storage.objects
  for all to authenticated
  using (bucket_id = 'catalog' and (select private.is_admin()))
  with check (bucket_id = 'catalog' and (select private.is_admin()));

-- Each customer's photos live under a folder named after their user id.
create policy "vehicles: owner manages" on storage.objects
  for all to authenticated
  using (bucket_id = 'vehicles'
    and (storage.foldername(name))[1] = (select auth.uid())::text)
  with check (bucket_id = 'vehicles'
    and (storage.foldername(name))[1] = (select auth.uid())::text);
create policy "vehicles: admins read" on storage.objects
  for select to authenticated
  using (bucket_id = 'vehicles' and (select private.is_admin()));

create function private.nightly_cleanup()
returns void language plpgsql security definer set search_path = '' as $$
begin
  delete from public.order_delivery_details where purge_after <= now();
  update public.password_reset_requests set status = 'expired'
  where (status = 'issued' and expires_at <= now())
    or (status = 'pending' and created_at < now() - interval '7 days');
  delete from private.idempotency_keys where created_at < now() - interval '30 days';
  delete from private.rate_limits where window_start < now() - interval '1 day';
  delete from private.webhook_events where received_at < now() - interval '30 days';
end $$;

create extension if not exists pg_cron with schema pg_catalog;
-- 03:00 in Baghdad.
select cron.schedule('nightly-cleanup', '0 0 * * *', 'select private.nightly_cleanup()');
