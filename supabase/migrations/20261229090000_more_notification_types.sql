-- On its own: a new value cannot be used in the transaction that adds it.
alter type public.notification_type add value 'message';
alter type public.notification_type add value 'extra';
alter type public.notification_type add value 'product_comment';
alter type public.notification_type add value 'service_comment';
alter type public.notification_type add value 'referral';
-- For the people who run the centre. Their entity is something in the panel.
alter type public.notification_type add value 'staff_booking';
alter type public.notification_type add value 'staff_order';
alter type public.notification_type add value 'staff_comment';
alter type public.notification_type add value 'staff_review';
alter type public.notification_type add value 'staff_request';
alter type public.notification_type add value 'staff_security';
