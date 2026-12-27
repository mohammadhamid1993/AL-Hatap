// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'customer_l10n.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class CustomerL10nAr extends CustomerL10n {
  CustomerL10nAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مركز الحطاب';

  @override
  String get home => 'الرئيسية';

  @override
  String get services => 'الخدمات';

  @override
  String get store => 'المتجر';

  @override
  String get bookings => 'حجوزاتي';

  @override
  String get account => 'حسابي';

  @override
  String get homeTitle => 'أهلًا بك';

  @override
  String get homeMessage =>
      'تبديل الزيت والصيانة والإطارات والإكسسوارات في مكان واحد.';

  @override
  String get browseServices => 'تصفّح الخدمات';

  @override
  String get openStore => 'افتح المتجر';

  @override
  String get servicesEmptyTitle => 'لا توجد خدمات لعرضها';

  @override
  String get servicesEmptyMessage =>
      'ستظهر الخدمات وأسعارها هنا بعد ربط التطبيق بالخادم.';

  @override
  String get storeEmptyTitle => 'لا توجد منتجات لعرضها';

  @override
  String get storeEmptyMessage => 'ستظهر المنتجات هنا بعد ربط التطبيق بالخادم.';

  @override
  String get bookingsEmptyTitle => 'لا توجد حجوزات';

  @override
  String get bookingsEmptyMessage =>
      'ستتمكن من حجز موعد ومتابعته هنا بعد ربط التطبيق بالخادم.';

  @override
  String get accountEmptyTitle => 'لم تسجّل الدخول';

  @override
  String get accountEmptyMessage =>
      'سيتوفر إنشاء الحساب وتسجيل الدخول بعد ربط التطبيق بالخادم.';
}
