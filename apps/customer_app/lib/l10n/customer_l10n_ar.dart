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
  String get openStore => 'افتح المتجر';

  @override
  String get servicesEmptyTitle => 'لا توجد خدمات لعرضها';

  @override
  String get servicesEmptyMessage => 'لم يضف المركز خدمات بعد.';

  @override
  String get storeEmptyTitle => 'لا توجد منتجات لعرضها';

  @override
  String get storeEmptyMessage => 'لا توجد منتجات تطابق اختيارك.';

  @override
  String get bookingsEmptyTitle => 'لا توجد حجوزات';

  @override
  String get bookingsEmptyMessage =>
      'احجز موعدك الأول واختر الوقت الذي يناسبك.';

  @override
  String get accountEmptyTitle => 'لم تسجّل الدخول';

  @override
  String get accountEmptyMessage =>
      'سجّل الدخول لحجز المواعيد ومتابعة طلباتك وجمع عمليات الولاء.';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get haveAccount => 'لدي حساب';

  @override
  String get noAccount => 'ليس لدي حساب';

  @override
  String get forgotPassword => 'نسيت كلمة المرور';

  @override
  String get resetIntro =>
      'اطلب رمزًا، وسيرسله المركز إلى رقمك المسجّل عبر واتساب. الرمز صالح 30 دقيقة.';

  @override
  String get requestCode => 'طلب الرمز';

  @override
  String get codeRequested =>
      'إذا كان الرقم مسجّلًا فسيصلك الرمز من المركز عبر واتساب.';

  @override
  String get haveCode => 'وصلني الرمز';

  @override
  String get resetCode => 'الرمز';

  @override
  String get newPassword => 'كلمة المرور الجديدة';

  @override
  String get setPassword => 'تعيين كلمة المرور';

  @override
  String get passwordChanged => 'تغيّرت كلمة المرور.';

  @override
  String get currentPassword => 'كلمة المرور الحالية';

  @override
  String get changePassword => 'تغيير كلمة المرور';

  @override
  String get profile => 'الملف الشخصي';

  @override
  String get marketing => 'استلام إشعارات العروض';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountMessage =>
      'يُحذف حسابك وسياراتك وعمليات الولاء والمكافآت نهائيًا، وتُلغى الحجوزات والطلبات غير المؤكدة. لا يمكن التراجع.';

  @override
  String get vehicles => 'سياراتي';

  @override
  String get addVehicle => 'إضافة سيارة';

  @override
  String get editVehicle => 'تعديل السيارة';

  @override
  String get vehiclesEmptyTitle => 'لا توجد سيارات';

  @override
  String get vehiclesEmptyMessage =>
      'أضف سيارتك لتحجز لها وتعرف القطع المناسبة.';

  @override
  String get photo => 'صورة السيارة';

  @override
  String get choosePhoto => 'اختيار صورة';

  @override
  String get removePhoto => 'إزالة الصورة';

  @override
  String get deleteVehicleMessage =>
      'تختفي السيارة من حسابك. يبقى سجل خدماتها محفوظًا لدى المركز.';

  @override
  String get serviceHistory => 'سجل الخدمات';

  @override
  String get serviceHistoryEmpty => 'لا توجد خدمات مسجّلة لهذه السيارة.';

  @override
  String get bookNow => 'احجز موعدًا';

  @override
  String get newBooking => 'حجز جديد';

  @override
  String priceFrom(String price) {
    return 'يبدأ من $price';
  }

  @override
  String get notBookable => 'هذه الخدمة لا تُحجز من التطبيق. تواصل مع المركز.';

  @override
  String get chooseServices => 'الخدمات';

  @override
  String get chooseVehicle => 'السيارة';

  @override
  String get chooseDay => 'اليوم';

  @override
  String get chooseTime => 'الوقت';

  @override
  String get noSlots => 'لا توجد أوقات متاحة في هذا اليوم.';

  @override
  String get noOpenDays => 'لم يحدد المركز أوقات العمل بعد.';

  @override
  String get useReward => 'استخدام تبديل الزيت المجاني';

  @override
  String get noteOptional => 'ملاحظات (اختياري)';

  @override
  String get estimatedTotal => 'السعر التقديري';

  @override
  String get duration => 'المدة التقريبية';

  @override
  String get sendBooking => 'إرسال الحجز';

  @override
  String get bookingSent => 'وصل حجزك إلى المركز. سنخبرك عند تأكيده.';

  @override
  String bookingNumber(int number) {
    return 'حجز رقم $number';
  }

  @override
  String get cancelBooking => 'إلغاء الحجز';

  @override
  String get cancelBookingMessage => 'سيُتاح الموعد لزبون آخر.';

  @override
  String cancelUntil(String duration) {
    return 'يمكنك الإلغاء من التطبيق قبل الموعد بـ $duration.';
  }

  @override
  String get freeOilChange => 'تبديل زيت مجاني';

  @override
  String get reason => 'السبب';

  @override
  String get search => 'ابحث عن منتج';

  @override
  String get allCategories => 'الكل';

  @override
  String get forMyCar => 'يناسب سيارتي';

  @override
  String get anyCar => 'كل السيارات';

  @override
  String get availabilityOnOrder =>
      'غير متوفر حاليًا. يمكنك طلبه ويؤكده المركز.';

  @override
  String get available => 'متوفر';

  @override
  String get fitsAll => 'يناسب جميع السيارات';

  @override
  String get fits => 'يناسب';

  @override
  String get specs => 'المواصفات';

  @override
  String get allModels => 'كل الموديلات';

  @override
  String yearsRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String get addToCart => 'أضف إلى السلة';

  @override
  String get addedToCart => 'أُضيف إلى السلة';

  @override
  String get cart => 'السلة';

  @override
  String get cartEmptyTitle => 'السلة فارغة';

  @override
  String get cartEmptyMessage => 'أضف منتجات من المتجر لتطلبها.';

  @override
  String get quantity => 'الكمية';

  @override
  String get increase => 'زيادة';

  @override
  String get decrease => 'تقليل';

  @override
  String get remove => 'إزالة';

  @override
  String get noLongerSold => 'لم يعد هذا المنتج معروضًا. أزله للمتابعة.';

  @override
  String get checkout => 'إتمام الطلب';

  @override
  String get receiveMethod => 'طريقة الاستلام';

  @override
  String get governorate => 'المحافظة';

  @override
  String get location => 'موقع التوصيل';

  @override
  String get chooseOnMap => 'تحديد الموقع على الخريطة';

  @override
  String get changeLocation => 'تغيير الموقع';

  @override
  String get locationChosen => 'تم تحديد الموقع';

  @override
  String get locationRequired => 'حدّد موقع التوصيل على الخريطة.';

  @override
  String get locationPrivacy =>
      'يُستخدم الموقع لتوصيل هذا الطلب فقط، ثم يُحذف بعد انتهائه.';

  @override
  String get useThisLocation => 'اعتماد هذا الموقع';

  @override
  String get myLocation => 'موقعي الحالي';

  @override
  String get locationUnavailable => 'تعذّر معرفة موقعك. حرّك الخريطة إليه.';

  @override
  String get mapHint => 'حرّك الخريطة حتى يصبح المؤشر فوق المكان.';

  @override
  String get sendOrder => 'إرسال الطلب';

  @override
  String get orderSent => 'وصل طلبك إلى المركز. سنخبرك عند تأكيده.';

  @override
  String get openMap => 'فتح الموقع في الخريطة';

  @override
  String get orders => 'طلباتي';

  @override
  String orderNumber(int number) {
    return 'طلب رقم $number';
  }

  @override
  String get ordersEmptyTitle => 'لا توجد طلبات';

  @override
  String get ordersEmptyMessage => 'ستظهر طلباتك من المتجر هنا.';

  @override
  String get cancelOrder => 'إلغاء الطلب';

  @override
  String get cancelOrderMessage => 'لن يصل الطلب إلى المركز بعد الإلغاء.';

  @override
  String get reorder => 'إعادة الطلب';

  @override
  String get share => 'مشاركة';

  @override
  String get contactWhatsApp => 'تواصل عبر واتساب';

  @override
  String orderQuestion(int number) {
    return 'مرحبًا، أستفسر عن الطلب رقم $number.';
  }

  @override
  String get track => 'متابعة الحالة';

  @override
  String get notFound => 'لم نجد هذه الصفحة في حسابك.';

  @override
  String get loyalty => 'بطاقة الولاء';

  @override
  String loyaltyRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count عملية لتبديل زيت مجاني',
      few: 'بقيت $count عمليات لتبديل زيت مجاني',
      two: 'بقيت عمليتان لتبديل زيت مجاني',
      one: 'بقيت عملية واحدة لتبديل زيت مجاني',
      zero: 'اكتملت البطاقة',
    );
    return '$_temp0';
  }

  @override
  String loyaltyProgress(int done, int target) {
    return '$done من $target';
  }

  @override
  String loyaltyRule(int target) {
    return 'كل $target عمليات تبديل زيت مدفوعة تمنحك عملية مجانية تشمل الزيت والفلتر وأجور العمل.';
  }

  @override
  String rewardsReady(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لديك $count تبديلات زيت مجانية',
      two: 'لديك تبديلا زيت مجانيان',
      one: 'لديك تبديل زيت مجاني',
    );
    return '$_temp0';
  }

  @override
  String get rewards => 'المكافآت';

  @override
  String rewardEarned(String date) {
    return 'استُحقت في $date';
  }

  @override
  String rewardUsed(String date) {
    return 'استُخدمت في $date';
  }

  @override
  String get history => 'سجل العمليات';

  @override
  String get historyEmpty => 'لا توجد عمليات مسجّلة بعد.';

  @override
  String get inviteTitle => 'هل زرت المركز من قبل؟';

  @override
  String get inviteMessage =>
      'أدخل رمز الدعوة الذي أرسله المركز لنقل عملياتك السابقة إلى حسابك.';

  @override
  String get inviteCode => 'رمز الدعوة';

  @override
  String get link => 'ربط';

  @override
  String get linked => 'انتقلت عملياتك السابقة إلى حسابك.';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get notificationsEmptyTitle => 'لا توجد إشعارات';

  @override
  String get notificationsEmptyMessage =>
      'ستصلك هنا تحديثات الحجوزات والطلبات والولاء.';

  @override
  String get markRead => 'تعليم الكل كمقروء';

  @override
  String get offers => 'العروض';

  @override
  String get featured => 'منتجات مميزة';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get visitUs => 'زيارة المركز';

  @override
  String unread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غير مقروء',
    );
    return '$_temp0';
  }

  @override
  String get pushOffer => 'فعّل الإشعارات لنخبرك فور تحديث حجوزاتك وطلباتك.';

  @override
  String get pushEnable => 'تفعيل الإشعارات';

  @override
  String get pushBlocked =>
      'الإشعارات موقوفة من إعدادات جهازك أو متصفحك. فعّلها من هناك لتصلك التحديثات.';

  @override
  String get pushOn => 'الإشعارات مفعّلة على هذا الجهاز.';

  @override
  String get pushDisable => 'إيقافها';

  @override
  String get privacy => 'سياسة الخصوصية';

  @override
  String get privacyIntro =>
      'يوضح هذا النص ما يحفظه تطبيق مركز الحطاب عنك، ولماذا، وكيف تحذفه.';

  @override
  String get privacyDataTitle => 'ما نحفظه';

  @override
  String get privacyData =>
      'اسمك ورقم هاتفك، وسياراتك وصورها إن أضفتها، وحجوزاتك وطلباتك وسجل الأعمال المنجزة لسياراتك وحالة الولاء. كلمة المرور تُحفظ مشفّرة ولا يستطيع أحد في المركز قراءتها.';

  @override
  String get privacyDeliveryTitle => 'عنوان التوصيل والموقع';

  @override
  String get privacyDelivery =>
      'نطلب موقع جهازك فقط عندما تضغط زر تحديد الموقع لطلب توصيل. نحفظ العنوان والموقع مع الطلب، ثم نحذفهما تلقائياً بعد انتهائه بمدة. لا نتتبع موقعك.';

  @override
  String get privacyUseTitle => 'كيف نستخدمها';

  @override
  String get privacyUse =>
      'لتنفيذ حجوزاتك وطلباتك، ومتابعة صيانة سياراتك، وإخبارك بالتحديثات. لا نرسل العروض إلا إذا وافقت. لا نبيع بياناتك، ولا نعرض إعلانات.';

  @override
  String get privacySharingTitle => 'من يعالجها معنا';

  @override
  String get privacySharing =>
      'تُحفظ البيانات لدى Supabase، ويُنشر موقعنا عبر Cloudflare. عند تفعيل الإشعارات يستلم OneSignal وخدمات Google وApple والمتصفح نص الإشعار ومعرّفاً لجهازك. عند فتح الخريطة تُطلب صورها من مزوّد خرائط. وإذا فتحت واتساب تنطبق سياسته.';

  @override
  String get privacyDeleteTitle => 'حذف حسابك';

  @override
  String get privacyDelete =>
      'افتح حسابي ثم الملف الشخصي ثم حذف الحساب، من التطبيق أو الموقع. نحذف الاسم والهاتف والعناوين والصور وأرقام اللوحات فوراً. تبقى المبالغ والتواريخ دون ارتباط بك لأن حسابات المركز تعتمد عليها.';

  @override
  String get privacyContactTitle => 'للسؤال عن بياناتك';

  @override
  String get privacyContact => 'تواصل مع المركز عبر واتساب أو زره في موقعه.';

  @override
  String get signUpPrivacy => 'بإنشاء الحساب أنت موافق على سياسة الخصوصية.';

  @override
  String wasPrice(String price) {
    return 'السعر السابق $price';
  }

  @override
  String discount(int percent) {
    return 'خصم $percent٪';
  }

  @override
  String get pauseSlides => 'إيقاف الحركة';

  @override
  String get playSlides => 'تشغيل الحركة';

  @override
  String get previousSlide => 'العرض السابق';

  @override
  String get nextSlide => 'العرض التالي';

  @override
  String get installApp => 'تثبيت التطبيق';

  @override
  String get installTitle => 'ثبّت تطبيق المركز على هاتفك';

  @override
  String get installMessage =>
      'يفتح من الشاشة الرئيسية بلمسة واحدة، وتصلك إشعارات حجوزاتك وطلباتك.';

  @override
  String get install => 'تثبيت';

  @override
  String get installHow => 'طريقة التثبيت';

  @override
  String get later => 'لاحقاً';

  @override
  String get gotIt => 'فهمت';

  @override
  String get installIos1 =>
      'اضغط زر المشاركة في المتصفح. قد تجده داخل زر النقاط الثلاث.';

  @override
  String get installIos2 => 'اختر «إضافة إلى الشاشة الرئيسية» ثم «إضافة».';

  @override
  String get installIos3 =>
      'افتح التطبيق من أيقونته الجديدة ثم فعّل الإشعارات.';

  @override
  String get installAndroid1 =>
      'افتح قائمة المتصفح (النقاط الثلاث أو الخطوط الثلاثة).';

  @override
  String get installAndroid2 =>
      'اختر «تثبيت التطبيق» أو «إضافة إلى الشاشة الرئيسية».';

  @override
  String get installAndroid3 => 'افتح التطبيق من أيقونته الجديدة.';

  @override
  String get installInApp1 =>
      'أنت تتصفح من داخل تطبيق آخر، ولا يمكن التثبيت من هنا.';

  @override
  String get installInApp2 =>
      'افتح قائمة هذه الصفحة واختر الفتح في المتصفح، مثل Safari أو Chrome.';

  @override
  String get installInApp3 => 'سيظهر لك اقتراح التثبيت هناك.';

  @override
  String get pushTitle => 'فعّل الإشعارات';
}
