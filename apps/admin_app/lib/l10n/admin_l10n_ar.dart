// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'admin_l10n.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AdminL10nAr extends AdminL10n {
  AdminL10nAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'إدارة الحطاب';

  @override
  String get dashboard => 'لوحة المتابعة';

  @override
  String get bookings => 'الحجوزات';

  @override
  String get orders => 'الطلبات';

  @override
  String get services => 'الخدمات';

  @override
  String get products => 'المنتجات';

  @override
  String get inventory => 'المخزون';

  @override
  String get customers => 'العملاء';

  @override
  String get offers => 'العروض';

  @override
  String get reports => 'التقارير';

  @override
  String get sectionEmptyTitle => 'لا توجد بيانات لعرضها';

  @override
  String get sectionEmptyMessage =>
      'ستظهر بيانات هذا القسم بعد ربط اللوحة بالخادم.';
}
