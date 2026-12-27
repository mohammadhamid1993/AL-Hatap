// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shared_l10n.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class SharedL10nAr extends SharedL10n {
  SharedL10nAr([String locale = 'ar']) : super(locale);

  @override
  String get centerName => 'مركز الحطاب لخدمة السيارات';

  @override
  String get settings => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get appearance => 'المظهر';

  @override
  String get appearanceDark => 'داكن';

  @override
  String get appearanceLight => 'نهاري';

  @override
  String get settingNotSaved => 'طُبّق التغيير، لكن تعذّر حفظه على هذا الجهاز.';

  @override
  String get openSourceLicenses => 'تراخيص البرمجيات';

  @override
  String get notFoundTitle => 'هذه الصفحة غير موجودة';

  @override
  String get notFoundMessage =>
      'قد يكون الرابط قديمًا أو مكتوبًا بشكل غير صحيح.';

  @override
  String get backToHome => 'العودة إلى الرئيسية';

  @override
  String get connectionMissing => 'التطبيق غير مربوط بالخادم بعد.';

  @override
  String connectionInvalid(String keys) {
    return 'إعدادات الخادم غير صالحة: $keys';
  }

  @override
  String get connectionInactive =>
      'إعدادات الخادم موجودة، ولم يُفعَّل الاتصال بعد.';
}
