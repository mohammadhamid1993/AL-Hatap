-- On its own: a new value cannot be used in the transaction that adds it.
alter type public.notification_type add value 'reminder';
alter type public.notification_type add value 'product';
alter type public.notification_type add value 'test';
