-- Reference data only. Safe to run again: nothing already edited is changed.

insert into public.service_categories (code, name_ar, name_en, sort_order) values
  ('oil_change', 'تبديل الزيت', 'Oil change', 1),
  ('maintenance', 'الصيانة', 'Maintenance', 2),
  ('tires', 'الإطارات', 'Tires', 3),
  ('accessories', 'الإكسسوارات', 'Accessories', 4)
on conflict (code) do nothing;

insert into public.governorates (code, name_ar, name_en, sort_order) values
  ('baghdad', 'بغداد', 'Baghdad', 1),
  ('basra', 'البصرة', 'Basra', 2),
  ('nineveh', 'نينوى', 'Nineveh', 3),
  ('erbil', 'أربيل', 'Erbil', 4),
  ('najaf', 'النجف', 'Najaf', 5),
  ('karbala', 'كربلاء', 'Karbala', 6),
  ('kirkuk', 'كركوك', 'Kirkuk', 7),
  ('sulaymaniyah', 'السليمانية', 'Sulaymaniyah', 8),
  ('duhok', 'دهوك', 'Duhok', 9),
  ('halabja', 'حلبجة', 'Halabja', 10),
  ('anbar', 'الأنبار', 'Anbar', 11),
  ('babil', 'بابل', 'Babil', 12),
  ('diyala', 'ديالى', 'Diyala', 13),
  ('dhi_qar', 'ذي قار', 'Dhi Qar', 14),
  ('maysan', 'ميسان', 'Maysan', 15),
  ('muthanna', 'المثنى', 'Muthanna', 16),
  ('qadisiyyah', 'القادسية', 'Al-Qadisiyyah', 17),
  ('saladin', 'صلاح الدين', 'Saladin', 18),
  ('wasit', 'واسط', 'Wasit', 19)
on conflict (code) do nothing;
