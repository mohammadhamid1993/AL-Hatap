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
  String get marketingOffer =>
      'هل تريد أن نخبرك بالعروض والمنتجات والخدمات الجديدة؟ توقفها متى شئت من ملفك الشخصي.';

  @override
  String get marketingAgree => 'نعم، أخبروني';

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
  String get pushOffer => 'ليصلك تأكيد حجوزاتك وطلباتك فورًا.';

  @override
  String get pushEnable => 'تفعيل الإشعارات';

  @override
  String get pushBlocked =>
      'الإشعارات موقوفة من إعدادات جهازك أو متصفحك. فعّلها من هناك لتصلك التحديثات.';

  @override
  String get privacy => 'سياسة الخصوصية';

  @override
  String get privacyIntro =>
      'يوضح هذا النص ما يحفظه تطبيق مركز الحطاب عنك، ولماذا، وكيف تحذفه.';

  @override
  String get privacyDataTitle => 'ما نحفظه';

  @override
  String get privacyData =>
      'اسمك ورقم هاتفك وصورتك الشخصية إن أضفتها، وسياراتك وصورها، وحجوزاتك وطلباتك وسجل الأعمال المنجزة لسياراتك وعدد زياراتك وحالة الولاء والكوبونات ومواعيد تذكيرك، ومن دعاك من أصدقائك، وإعجاباتك وتعليقاتك، وتقييماتك التي يراها المركز. كلمة المرور تُحفظ مشفّرة ولا يستطيع أحد في المركز قراءتها.';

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
      'تُحفظ البيانات لدى Supabase، ويُنشر موقعنا عبر Cloudflare، وقد يتأكد Cloudflare عند تسجيل الدخول أنك لست برنامجًا آليًا. عند تفعيل الإشعارات يستلم OneSignal وخدمات Google وApple والمتصفح نص الإشعار ومعرّفاً لجهازك. عند فتح الخريطة تُطلب صورها من مزوّد خرائط. وإذا فتحت واتساب تنطبق سياسته.';

  @override
  String get privacyDeleteTitle => 'حذف حسابك';

  @override
  String get privacyDelete =>
      'افتح حسابي ثم الملف الشخصي ثم حذف الحساب، من التطبيق أو الموقع. نحذف الاسم والهاتف والعناوين والصور والتعليقات والإعجابات وأرقام اللوحات فوراً. تبقى المبالغ والتواريخ دون ارتباط بك لأن حسابات المركز تعتمد عليها.';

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

  @override
  String get linkVisits => 'ربط زياراتي السابقة';

  @override
  String get oilTitle => 'موعد تبديل الزيت';

  @override
  String get oilOther => 'سيارة أخرى';

  @override
  String get oilOff => 'التذكير متوقف';

  @override
  String get oilRemind => 'ذكّرني قبل الموعد';

  @override
  String get oilRemindHelp =>
      'إشعار قبل 7 أيام، وقبل يوم واحد، وفي يوم الموعد.';

  @override
  String get oilEdit => 'تغيير الموعد';

  @override
  String get oilDate => 'موعد التبديل القادم';

  @override
  String get includes => 'تشمل الخدمة';

  @override
  String get chooseServiceFirst => 'اختر خدمة واحدة على الأقل.';

  @override
  String get chooseVehicleFirst => 'أضف سيارتك لتكمل الحجز.';

  @override
  String get chooseTimeFirst => 'اختر الوقت.';

  @override
  String get tabAll => 'الكل';

  @override
  String get tabActive => 'قيد التنفيذ';

  @override
  String get tabDone => 'مكتملة';

  @override
  String get nothingInTab => 'لا يوجد شيء هنا الآن.';

  @override
  String get bookAgain => 'احجز مرة أخرى';

  @override
  String get rateBooking => 'كيف كانت خدمتنا؟';

  @override
  String get rateOrder => 'كيف كان طلبك؟';

  @override
  String get rateMessage => 'رأيك يصل إلى إدارة المركز ويساعدنا على التحسّن.';

  @override
  String get rateComment => 'أخبرنا المزيد (اختياري)';

  @override
  String get rateSend => 'إرسال التقييم';

  @override
  String get rateThanks => 'شكرًا لك. وصل تقييمك إلى المركز.';

  @override
  String get yourReview => 'تقييمك';

  @override
  String get rateNow => 'قيّم الآن';

  @override
  String get coupon => 'كوبون الخصم';

  @override
  String get couponApply => 'تطبيق';

  @override
  String get couponRemove => 'إزالة الكوبون';

  @override
  String get favorites => 'المفضلة';

  @override
  String get favoriteAdd => 'أعجبني';

  @override
  String get favoriteRemove => 'إلغاء الإعجاب';

  @override
  String get favoritesEmptyTitle => 'لا توجد منتجات محفوظة';

  @override
  String get favoritesEmptyMessage =>
      'المنتجات التي تضغط قلبها تجدها هنا. نخبرك عندما تتوفر أو ينخفض سعرها.';

  @override
  String get historyDocument => 'سجل الصيانة';

  @override
  String get historyShare => 'حفظ أو مشاركة PDF';

  @override
  String get historyOpen => 'عرض السجل وتنزيله';

  @override
  String get historyTotal => 'مجموع المدفوع';

  @override
  String get plate => 'رقم اللوحة';

  @override
  String get pushFailed =>
      'تعذّر تشغيل الإشعارات الخارجية على هذا الجهاز الآن. تبقى كل الإشعارات في هذه الصفحة. أعد فتح التطبيق، وإن استمرت المشكلة فأخبر المركز.';

  @override
  String get pushUnsupported =>
      'هذا المتصفح لا يدعم الإشعارات الخارجية. ثبّت التطبيق على هاتفك أو افتحه من Chrome.';

  @override
  String get ourServices => 'خدماتنا';

  @override
  String oilDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقي $count يومًا',
      few: 'بقيت $count أيام',
      two: 'بقي يومان',
      one: 'بقي يوم واحد',
      zero: 'موعد التبديل اليوم',
    );
    return '$_temp0';
  }

  @override
  String oilDaysLate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تأخر $count يومًا',
      few: 'تأخر $count أيام',
      two: 'تأخر يومين',
      one: 'تأخر يومًا واحدًا',
    );
    return '$_temp0';
  }

  @override
  String oilDueOn(String date) {
    return 'الموعد القادم: $date';
  }

  @override
  String oilLast(String date) {
    return 'آخر تبديل: $date';
  }

  @override
  String endsInDays(String days, String hours) {
    return 'ينتهي خلال $days ي $hours س';
  }

  @override
  String endsInHours(String hours, String minutes) {
    return 'ينتهي خلال $hours س $minutes د';
  }

  @override
  String moreItems(String count) {
    return 'و$count أخرى';
  }

  @override
  String stars(String count) {
    return '$count من 5';
  }

  @override
  String historyMade(String date) {
    return 'أُنشئ في $date';
  }

  @override
  String get back => 'رجوع';

  @override
  String get searchAll => 'ابحث عن خدمة أو منتج';

  @override
  String get searchNothing => 'لا توجد نتائج لهذا البحث.';

  @override
  String get products => 'المنتجات';

  @override
  String get nextVisit => 'موعدك القادم';

  @override
  String get today => 'اليوم';

  @override
  String get tomorrow => 'غدًا';

  @override
  String inDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $count يومًا',
      few: 'بعد $count أيام',
      two: 'بعد يومين',
    );
    return '$_temp0';
  }

  @override
  String inHours(String hours, String minutes) {
    return 'بعد $hours س $minutes د';
  }

  @override
  String inMinutes(String minutes) {
    return 'بعد $minutes د';
  }

  @override
  String get nowDue => 'حان الموعد';

  @override
  String get directions => 'الاتجاهات';

  @override
  String get changeTime => 'تغيير الموعد';

  @override
  String get timeChanged => 'تغيّر موعدك. سنخبرك عند تأكيده.';

  @override
  String currentTime(String time) {
    return 'الموعد الحالي: $time';
  }

  @override
  String get quickBooking => 'حجز سريع';

  @override
  String get nearestTimes => 'أقرب المواعيد';

  @override
  String get otherTime => 'وقت آخر';

  @override
  String get addService => 'إضافة خدمة أخرى';

  @override
  String get noNearest => 'لا توجد مواعيد قريبة. اختر يومًا آخر.';

  @override
  String get extraTitle => 'عمل إضافي مقترح';

  @override
  String get extraMessage => 'لن ننفّذه إلا بموافقتك.';

  @override
  String get extraAccept => 'موافق';

  @override
  String get extraDecline => 'لا أريده';

  @override
  String get extraWaiting => 'بانتظار موافقتك على عمل إضافي';

  @override
  String extraStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'waiting': 'بانتظار ردك',
      'accepted': 'وافقت عليه',
      'declined': 'رفضته',
      'withdrawn': 'سحبه المركز',
      'other': '$status',
    });
    return '$_temp0';
  }

  @override
  String likes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إعجابًا',
      few: '$count إعجابات',
      two: 'إعجابان',
      one: 'إعجاب واحد',
      zero: 'لا إعجابات',
    );
    return '$_temp0';
  }

  @override
  String get comments => 'التعليقات';

  @override
  String commentsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تعليقًا',
      few: '$count تعليقات',
      two: 'تعليقان',
      one: 'تعليق واحد',
      zero: 'لا تعليقات',
    );
    return '$_temp0';
  }

  @override
  String get commentsClosed => 'التعليقات مغلقة.';

  @override
  String get commentsEmpty => 'كن أول من يعلّق.';

  @override
  String get commentWrite => 'اكتب تعليقًا';

  @override
  String get commentSignIn => 'سجّل الدخول لتعلّق';

  @override
  String get commentSend => 'إرسال';

  @override
  String get reply => 'رد';

  @override
  String replyTo(String name) {
    return 'الرد على $name';
  }

  @override
  String get commentDelete => 'حذف التعليق';

  @override
  String get commentDeleteMessage => 'تُحذف الردود عليه معه.';

  @override
  String get centreBadge => 'المركز';

  @override
  String get someone => 'زبون';

  @override
  String get avatarChoose => 'اختيار صورة شخصية';

  @override
  String get avatarRemove => 'إزالة الصورة';

  @override
  String get about => 'عن المركز';

  @override
  String get aboutDefault =>
      'مركز الحطاب لخدمة السيارات: تبديل الزيت والصيانة والإطارات والإكسسوارات في مكان واحد.';

  @override
  String get workingHours => 'أوقات العمل';

  @override
  String get closed => 'مغلق';

  @override
  String version(String number) {
    return 'الإصدار $number';
  }

  @override
  String photoCredits(String names) {
    return 'صور: $names (CC BY 2.0، بعد التعديل)';
  }

  @override
  String level(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'silver': 'فضي',
      'gold': 'ذهبي',
      'diamond': 'ماسي',
      'other': 'جديد',
    });
    return '$_temp0';
  }

  @override
  String get levelTitle => 'مستواك';

  @override
  String visitsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count زيارة',
      few: '$count زيارات',
      two: 'زيارتان',
      one: 'زيارة واحدة',
      zero: 'لا زيارات بعد',
    );
    return '$_temp0';
  }

  @override
  String levelNext(int count, String level) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بقيت $count زيارة إلى المستوى ال$level',
      few: 'بقيت $count زيارات إلى المستوى ال$level',
      two: 'بقيت زيارتان إلى المستوى ال$level',
      one: 'بقيت زيارة واحدة إلى المستوى ال$level',
    );
    return '$_temp0';
  }

  @override
  String get myCoupons => 'كوبوناتي';

  @override
  String couponUntil(String date) {
    return 'صالح حتى $date';
  }

  @override
  String get couponUse => 'اكتبه عند إتمام الطلب من المتجر.';

  @override
  String get copy => 'نسخ';

  @override
  String get copied => 'نُسخ الرمز.';

  @override
  String get friendTitle => 'ادعُ صديقًا';

  @override
  String friendMessage(String amount) {
    return 'عندما ينجز صديقك أول خدمة يحصل كل منكما على كوبون بقيمة $amount.';
  }

  @override
  String get friendShare => 'مشاركة الدعوة';

  @override
  String friendText(String amount, String link) {
    return 'سجّل في مركز الحطاب من هذا الرابط واحصل على كوبون بقيمة $amount بعد أول خدمة: $link';
  }

  @override
  String get friendCode => 'رمز صديقك (اختياري)';

  @override
  String get invitedTitle => 'حسابك جاهز';

  @override
  String invitedMessage(String name) {
    return 'أهلًا $name. اختر كلمة مرور لتفتح حسابك وتجد فيه سياراتك وخدماتك.';
  }

  @override
  String get invitedSignIn =>
      'لهذا الرقم حساب. اكتب كلمة مروره لتنتقل إليه سياراتك وخدماتك.';

  @override
  String get invitedOpen => 'فتح حسابي';

  @override
  String get invitedInvalid =>
      'انتهت صلاحية رابط الدعوة أو استُخدم من قبل. إذا فتحت حسابك فسجّل الدخول، أو اطلب من المركز رابطًا جديدًا.';

  @override
  String fitsYourCar(String car) {
    return 'يناسب سيارتك $car';
  }

  @override
  String get fitsBadge => 'يناسب سيارتك';

  @override
  String get allProducts => 'كل المنتجات';

  @override
  String get privacyPublicTitle => 'ما يراه الجميع';

  @override
  String get privacyPublic =>
      'إذا كتبت تعليقًا فسيظهر للجميع مع اسمك وصورتك الشخصية. يمكنك حذف تعليقك متى شئت. أما الإعجاب فيظهر عدده فقط دون اسمك.';

  @override
  String get book => 'احجز';

  @override
  String get chooseService => 'اختر خدمتك';

  @override
  String get levelHere => 'أنت هنا';

  @override
  String get levelReached => 'وصلت إليه';

  @override
  String get sounds => 'الأصوات';

  @override
  String get soundsHint =>
      'عند إرسال حجز أو طلب، والإعجاب، وتقدّم عدّاد الولاء';

  @override
  String get couponCheckTotal => 'طُبّق الكوبون. راجع المجموع ثم أرسل الطلب.';

  @override
  String get carHello => 'أهلًا بك';

  @override
  String get carNoneTitle => 'أضف سيارتك';

  @override
  String get carNoneMessage => 'لنعرض لك ما يناسبها ونذكّرك بموعد الزيت';

  @override
  String get carAddMine => 'إضافة سيارتي';

  @override
  String get carAddOther => 'إضافة سيارة أخرى';

  @override
  String get carAddPhoto => 'إضافة صورة';

  @override
  String get carSwitch => 'تبديل';

  @override
  String get carPlateCountry => 'العراق';

  @override
  String get carLastVisit => 'آخر زيارة';

  @override
  String get carNoVisit => 'لا توجد زيارة بعد';

  @override
  String get carNextOil => 'الزيت القادم';

  @override
  String get carNoOil => 'بعد أول تبديل';

  @override
  String get carHistory => 'السجل';

  @override
  String carServices(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خدمة',
      few: '$count خدمات',
      two: 'خدمتان',
      one: 'خدمة واحدة',
      zero: 'لا خدمات بعد',
    );
    return '$_temp0';
  }

  @override
  String get carFits => 'مناسب لسيارتك';

  @override
  String get carOilSoon => 'حان موعده قريبًا';

  @override
  String get carOilLate => 'فات موعده';

  @override
  String carMine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'سياراتي: $count سيارة',
      few: 'سياراتي: $count سيارات',
      two: 'سياراتي: سيارتان',
      one: 'سيارتي',
    );
    return '$_temp0';
  }

  @override
  String get carBookThis => 'احجز لهذه السيارة';

  @override
  String get carNoPhoto => 'لم تُضف صورة بعد';
}
