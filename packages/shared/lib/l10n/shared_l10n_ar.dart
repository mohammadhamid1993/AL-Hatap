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
  String serverError(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'invalid_phone': 'رقم الهاتف غير صحيح. اكتبه مثل 07701234567.',
      'invalid_name': 'اكتب اسمًا من حرفين على الأقل.',
      'invalid_credentials': 'رقم الهاتف أو كلمة المرور غير صحيحة.',
      'user_already_exists':
          'هذا الرقم مسجّل. سجّل الدخول أو اطلب استعادة كلمة المرور.',
      'weak_password': 'كلمة المرور قصيرة. استخدم 8 أحرف على الأقل.',
      'same_password': 'كلمة المرور الجديدة مطابقة للحالية.',
      'over_request_rate_limit': 'محاولات كثيرة. انتظر قليلًا ثم حاول مجددًا.',
      'invalid_code': 'الرمز غير صحيح أو انتهت صلاحيته.',
      'mfa_verification_failed': 'رمز تطبيق المصادقة غير صحيح.',
      'account_blocked': 'حسابك موقوف. تواصل مع المركز.',
      'not_authenticated': 'سجّل الدخول أولًا.',
      'forbidden': 'ليست لديك صلاحية لهذا الإجراء.',
      'not_found': 'لم يعد هذا العنصر موجودًا.',
      'slot_unavailable': 'لم يعد هذا الموعد متاحًا. اختر وقتًا آخر.',
      'service_unavailable': 'إحدى الخدمات المختارة لم تعد متاحة.',
      'too_many_bookings': 'بلغت الحد الأقصى للحجوزات المفتوحة.',
      'too_late_to_cancel':
          'انتهى وقت تغيير الحجز أو إلغائه من التطبيق. تواصل مع المركز.',
      'vehicle_not_found': 'السيارة المختارة غير موجودة.',
      'vehicle_has_bookings': 'لهذه السيارة حجز مفتوح. ألغِ الحجز أولًا.',
      'too_many_vehicles': 'بلغت الحد الأقصى للسيارات.',
      'invalid_year': 'سنة الصنع غير صحيحة.',
      'no_reward_available': 'لا توجد مكافأة متاحة.',
      'reward_not_applicable': 'المكافأة لتبديل الزيت فقط.',
      'reward_must_be_free': 'مع المكافأة يكون المبلغ صفرًا.',
      'reward_available': 'لدى الزبون تبديل زيت مجاني لم يُستخدم.',
      'reward_already_used':
          'استُخدمت المكافأة الناتجة عن هذه العملية، فلا يمكن إلغاؤها.',
      'product_unavailable': 'أحد المنتجات لم يعد معروضًا. راجع السلة.',
      'price_changed': 'تغيّر السعر. راجع الإجمالي الجديد ثم أرسل الطلب.',
      'too_many_orders': 'لديك طلبات كثيرة بانتظار التأكيد.',
      'delivery_unavailable': 'التوصيل غير متاح لهذه المحافظة.',
      'has_active_orders':
          'لديك طلب أو حجز قيد التنفيذ. يمكن حذف الحساب بعد انتهائه.',
      'is_admin': 'لا يمكن حذف حساب المدير.',
      'invalid_transition': 'تغيّرت الحالة. حدّث الصفحة وحاول مجددًا.',
      'insufficient_stock': 'الكمية في المخزون لا تكفي.',
      'reason_required': 'اكتب السبب.',
      'invalid_amount': 'المبلغ غير صحيح.',
      'invalid_quantity': 'الكمية غير صحيحة.',
      'invalid_value': 'إحدى القيم غير صحيحة.',
      'invalid_period': 'الفترة غير صحيحة.',
      'already_exists': 'هذا العنصر موجود مسبقًا.',
      'already_voided': 'أُلغيت هذه العملية من قبل.',
      'in_use': 'لا يمكن الحذف لأن سجلات أخرى تستخدم هذا العنصر. يمكنك تعطيله.',
      'account_exists': 'لهذا الرقم حساب في التطبيق.',
      'customer_exists': 'هذا الزبون مسجّل من قبل.',
      'customer_not_found': 'لم يعد هذا الزبون موجودًا.',
      'order_not_editable': 'لا يمكن تعديل هذا الطلب.',
      'already_queued': 'الإشعار بانتظار الإرسال أصلاً.',
      'offer_not_showing': 'العرض غير معروض الآن. فعّله وتأكد من تاريخه.',
      'already_announced': 'أُرسل إشعار بهذا العرض من قبل.',
      'file_too_large': 'الصورة كبيرة. الحد 5 ميغابايت.',
      'coupon_invalid': 'هذا الكوبون غير صحيح.',
      'coupon_expired': 'انتهت صلاحية هذا الكوبون.',
      'coupon_minimum': 'المبلغ أقل من الحد الأدنى لهذا الكوبون.',
      'coupon_already_used': 'استخدمت هذا الكوبون من قبل.',
      'coupon_used_up': 'نفد عدد استخدامات هذا الكوبون.',
      'already_reviewed': 'وصلنا تقييمك من قبل. شكرًا لك.',
      'invalid_date': 'اختر تاريخًا بعد اليوم.',
      'comments_closed': 'التعليقات مغلقة.',
      'too_many_attempts': 'محاولات كثيرة. حاول بعد قليل.',
      'booking_not_movable': 'لا يمكن تغيير موعد هذا الحجز الآن.',
      'booking_not_open': 'انتهى هذا الحجز.',
      'already_answered': 'وصلنا ردك من قبل.',
      'not_a_new_customer': 'رمز الصديق للزبائن الجدد فقط.',
      'already_invited': 'استخدمت رمز صديق من قبل.',
      'captcha_failed': 'تعذّر التحقق من أنك لست برنامجًا آليًا. حاول مجددًا.',
      'no_account': 'ليس لهذا الزبون حساب في التطبيق.',
      'no_account_with_phone': 'لا يوجد حساب بهذا الرقم. يجب أن يسجّل الموظف في تطبيق الزبائن أولًا.',
      'is_owner': 'لا يمكن تغيير صلاحيات المالك.',
      'no_recipients': 'لا يوجد زبون يصله هذا الإشعار الآن.',
      'invalid_levels': 'يجب أن يحتاج كل مستوى زيارات أكثر من الذي قبله.',
      'other': 'تعذّر تنفيذ الطلب. حاول مجددًا.',
    });
    return '$_temp0';
  }

  @override
  String get errorNetwork => 'لا يوجد اتصال بالإنترنت. حاول مجددًا.';

  @override
  String get errorSession => 'انتهت جلستك. سجّل الدخول من جديد.';

  @override
  String get errorUnexpected => 'حدث خطأ غير متوقع. حاول مجددًا.';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get offlineNotice =>
      'لا يوجد اتصال. تظهر آخر بيانات محفوظة على هذا الجهاز.';

  @override
  String get captchaTitle => 'لحظة، نتأكد أنك لست روبوتًا';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get delete => 'حذف';

  @override
  String get saved => 'تم الحفظ';

  @override
  String get phone => 'رقم الهاتف';

  @override
  String get password => 'كلمة المرور';

  @override
  String get showPassword => 'إظهار كلمة المرور';

  @override
  String get hidePassword => 'إخفاء كلمة المرور';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get fieldRequired => 'هذا الحقل مطلوب';

  @override
  String get passwordRule => '8 أحرف على الأقل';

  @override
  String get notConnectedTitle => 'التطبيق غير جاهز بعد';

  @override
  String price(String amount) {
    return '$amount د.ع';
  }

  @override
  String get free => 'مجانًا';

  @override
  String minutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دقيقة',
      few: '$count دقائق',
      two: 'دقيقتان',
      one: 'دقيقة',
    );
    return '$_temp0';
  }

  @override
  String bookingStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'pending': 'بانتظار التأكيد',
      'confirmed': 'مؤكد',
      'in_progress': 'قيد التنفيذ',
      'completed': 'مكتمل',
      'cancelled': 'ملغى',
      'other': '$status',
    });
    return '$_temp0';
  }

  @override
  String orderStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'pending_confirmation': 'بانتظار التأكيد',
      'preparing': 'قيد التجهيز',
      'ready_for_pickup': 'جاهز للاستلام',
      'out_for_delivery': 'قيد التوصيل',
      'completed': 'مكتمل',
      'rejected': 'مرفوض',
      'cancelled': 'ملغى',
      'other': '$status',
    });
    return '$_temp0';
  }

  @override
  String fulfillment(String method) {
    String _temp0 = intl.Intl.selectLogic(method, {
      'delivery': 'توصيل',
      'pickup': 'استلام من المركز',
      'other': '$method',
    });
    return '$_temp0';
  }

  @override
  String get loadMore => 'عرض المزيد';

  @override
  String get cannotOpen => 'تعذّر فتح هذا الرابط على جهازك.';

  @override
  String get subtotal => 'المجموع';

  @override
  String get discount => 'الخصم';

  @override
  String discountWithCode(String code) {
    return 'الخصم ($code)';
  }

  @override
  String get deliveryFee => 'رسوم التوصيل';

  @override
  String get total => 'الإجمالي';

  @override
  String get payInCash => 'الدفع نقدًا عند التسليم';

  @override
  String get make => 'الشركة';

  @override
  String get model => 'الموديل';

  @override
  String get other => 'غير موجود في القائمة';

  @override
  String get makeName => 'اسم الشركة';

  @override
  String get modelName => 'اسم الموديل';

  @override
  String get year => 'سنة الصنع';

  @override
  String get plate => 'رقم اللوحة';

  @override
  String get add => 'إضافة';

  @override
  String get edit => 'تعديل';

  @override
  String get close => 'إغلاق';

  @override
  String get search => 'بحث';

  @override
  String get unsavedTitle => 'لم تُحفظ التعديلات';

  @override
  String get unsavedMessage => 'إذا خرجت الآن فستفقد ما كتبته في هذه الصفحة.';

  @override
  String get unsavedLeave => 'الخروج دون حفظ';
}
