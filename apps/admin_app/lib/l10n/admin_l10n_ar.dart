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
  String get reason => 'السبب';

  @override
  String numberBetween(Object min, Object max) {
    return 'اكتب رقماً بين $min و$max';
  }

  @override
  String codeSendOnly(Object phone) {
    return 'أرسله إلى هذا الرقم فقط: $phone';
  }

  @override
  String validUntil(Object time) {
    return 'صالح حتى $time';
  }

  @override
  String get sendWhatsApp => 'إرسال عبر واتساب';

  @override
  String get makeMainPicture => 'اجعلها الصورة الرئيسية';

  @override
  String get addPicture => 'إضافة صورة';

  @override
  String get rewardFound => 'لدى العميل تبديل زيت مجاني';

  @override
  String get rewardFoundMessage =>
      'هل يُستخدم التبديل المجاني الآن أم يُحفظ لزيارة أخرى؟';

  @override
  String get rewardKeep => 'حفظه لزيارة أخرى';

  @override
  String get rewardUse => 'استخدام التبديل المجاني';

  @override
  String get hidden => 'مخفي';

  @override
  String get notFound => 'هذا العنصر غير موجود أو حُذف.';

  @override
  String get deniedTitle => 'هذا الحساب ليس حساب إدارة';

  @override
  String get deniedMessage =>
      'اطلب من مالك المركز إضافتك من الإعدادات ثم الموظفون، أو سجّل الدخول بحساب آخر.';

  @override
  String get codePrompt => 'افتح تطبيق المصادقة واكتب الرمز الظاهر فيه.';

  @override
  String get authenticatorCode => 'رمز المصادقة';

  @override
  String get sixDigits => 'الرمز من 6 أرقام';

  @override
  String get confirm => 'تأكيد';

  @override
  String get enrolIntro =>
      'لوحة الإدارة تحتاج خطوة تحقق ثانية. ثبّت تطبيق مصادقة مثل Google Authenticator على هاتفك ثم ابدأ.';

  @override
  String get enrolStart => 'بدء الإعداد';

  @override
  String get enrolQr =>
      'امسح هذا الرمز بتطبيق المصادقة، ثم اكتب الرقم الذي يظهر.';

  @override
  String get enrolByHand => 'أو أدخل هذا المفتاح يدوياً';

  @override
  String get today => 'اليوم';

  @override
  String get last7Days => 'آخر 7 أيام';

  @override
  String get last30Days => 'آخر 30 يوماً';

  @override
  String get customPeriod => 'فترة مخصصة';

  @override
  String get periodTooLong => 'أقصى فترة سنة واحدة.';

  @override
  String get topProducts => 'المنتجات الأكثر مبيعاً';

  @override
  String get topServices => 'الخدمات الأكثر طلباً';

  @override
  String get waitingOrders => 'طلبات بانتظار التأكيد';

  @override
  String get waitingBookings => 'حجوزات بانتظار التأكيد';

  @override
  String get nothingWaiting => 'لا شيء بانتظارك.';

  @override
  String get lowStock => 'مخزون منخفض';

  @override
  String get low => 'منخفض';

  @override
  String get passwordRequests => 'طلبات كلمة المرور';

  @override
  String get revenue => 'الإيرادات';

  @override
  String get revenueProducts => 'المنتجات';

  @override
  String get revenueServices => 'الخدمات';

  @override
  String get revenueNote =>
      'الإيرادات هي المبالغ المستلمة من الطلبات والخدمات المكتملة، وليست الأرباح.';

  @override
  String get noneInPeriod => 'لا توجد بيانات في هذه الفترة.';

  @override
  String get newCustomers => 'عملاء جدد';

  @override
  String get totalCustomers => 'كل العملاء';

  @override
  String get deletedCustomer => 'عميل محذوف';

  @override
  String get waiting => 'بانتظار التأكيد';

  @override
  String get day => 'يوم';

  @override
  String get week => 'أسبوع';

  @override
  String get month => 'شهر';

  @override
  String get monthHint => 'الرقم هو عدد الحجوزات. اضغط على اليوم لعرضها.';

  @override
  String bookingCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حجزاً',
      few: '$count حجوزات',
      two: 'حجزان',
      one: 'حجز واحد',
      zero: 'لا حجوزات',
    );
    return '$_temp0';
  }

  @override
  String get noBookings => 'لا توجد حجوزات';

  @override
  String get noBookingsMessage => 'لا حجوزات في هذه الفترة.';

  @override
  String bookingNumber(Object number) {
    return 'حجز رقم $number';
  }

  @override
  String get customerNote => 'ملاحظة العميل';

  @override
  String bookingMessage(Object number, Object time, Object status) {
    return 'مرحباً، بخصوص حجزك رقم $number في مركز الحطاب بتاريخ $time. الحالة: $status.';
  }

  @override
  String priceFrom(Object price) {
    return 'يبدأ من $price';
  }

  @override
  String get rewardRequested => 'طلب استخدام التبديل المجاني';

  @override
  String get confirmBooking => 'قبول';

  @override
  String get startWork => 'بدء العمل';

  @override
  String get completeBooking => 'إنهاء الحجز';

  @override
  String get completeIntro => 'اكتب المبلغ المستلم عن كل خدمة.';

  @override
  String get cancelBooking => 'إلغاء الحجز';

  @override
  String get history => 'سجل الحالات';

  @override
  String get call => 'اتصال';

  @override
  String get openCustomer => 'فتح ملف العميل';

  @override
  String orderNumber(Object number) {
    return 'طلب رقم $number';
  }

  @override
  String get active => 'قيد التنفيذ';

  @override
  String get ended => 'منتهية';

  @override
  String get all => 'الكل';

  @override
  String get noOrders => 'لا توجد طلبات';

  @override
  String get noOrdersMessage => 'لا طلبات ضمن هذا التصنيف.';

  @override
  String get invoice => 'الفاتورة';

  @override
  String get notEnoughStock => 'المخزون لا يكفي';

  @override
  String get notEnoughStockMessage =>
      'لم يتغير الطلب. أضف الكمية الناقصة إلى المخزون أو ارفض الطلب.';

  @override
  String neededOfAvailable(Object needed, Object available) {
    return 'المطلوب $needed، المتوفر $available';
  }

  @override
  String get editDeliveryFee => 'تعديل أجرة التوصيل';

  @override
  String get confirmOrder => 'قبول الطلب';

  @override
  String get markReady => 'جاهز للاستلام';

  @override
  String get markOut => 'خرج للتوصيل';

  @override
  String get markCompleted => 'تم التسليم';

  @override
  String orderMessage(Object number, Object total, Object status) {
    return 'مرحباً، بخصوص طلبك رقم $number من مركز الحطاب بمبلغ $total. الحالة: $status.';
  }

  @override
  String get rejectOrder => 'رفض الطلب';

  @override
  String get cancelOrder => 'إلغاء الطلب';

  @override
  String get locationRemoved => 'حُذف موقع التوصيل بعد انتهاء مدة الاحتفاظ به.';

  @override
  String get openMap => 'فتح الموقع في الخريطة';

  @override
  String get print => 'طباعة';

  @override
  String get shareInvoice => 'مشاركة الفاتورة';

  @override
  String get customer => 'العميل';

  @override
  String get receiving => 'الاستلام';

  @override
  String get category => 'التصنيف';

  @override
  String get categories => 'التصنيفات';

  @override
  String get nameAr => 'الاسم بالعربية';

  @override
  String get nameEn => 'الاسم بالإنجليزية (اختياري)';

  @override
  String get visible => 'ظاهر للعملاء';

  @override
  String get categoryEmpty => 'لا توجد خدمات في هذا التصنيف.';

  @override
  String get newService => 'خدمة جديدة';

  @override
  String get editService => 'تعديل الخدمة';

  @override
  String get deleteForever => 'سيُحذف نهائياً ولا يمكن التراجع.';

  @override
  String get descriptionAr => 'الوصف بالعربية';

  @override
  String get descriptionEn => 'الوصف بالإنجليزية (اختياري)';

  @override
  String get price => 'السعر (د.ع)';

  @override
  String get priceIsStarting => 'السعر يبدأ من هذا المبلغ';

  @override
  String get durationMinutes => 'المدة بالدقائق';

  @override
  String get sortOrder => 'الترتيب';

  @override
  String get sortOrderHelp => 'الرقم الأصغر يظهر أولاً';

  @override
  String get countsForLoyalty => 'تُحسب ضمن برنامج الولاء (تبديل زيت)';

  @override
  String get bookable => 'يمكن حجزها من التطبيق';

  @override
  String get noProducts => 'لا توجد منتجات';

  @override
  String get noProductsMessage =>
      'لا منتجات تطابق البحث، أو لم تُضف منتجات بعد.';

  @override
  String get featured => 'منتج مميز';

  @override
  String get noCategories => 'لا توجد تصنيفات بعد.';

  @override
  String get newProduct => 'منتج جديد';

  @override
  String get editProduct => 'تعديل المنتج';

  @override
  String get addSpec => 'إضافة مواصفة';

  @override
  String get specLabelAr => 'المواصفة بالعربية';

  @override
  String get specValueAr => 'القيمة بالعربية';

  @override
  String get specLabelEn => 'المواصفة بالإنجليزية (اختياري)';

  @override
  String get specValueEn => 'القيمة بالإنجليزية (اختياري)';

  @override
  String get specs => 'المواصفات';

  @override
  String get addFit => 'إضافة سيارة متوافقة';

  @override
  String get allModels => 'كل الموديلات';

  @override
  String get yearFrom => 'من سنة (اختياري)';

  @override
  String get yearTo => 'إلى سنة (اختياري)';

  @override
  String get fits => 'السيارات المتوافقة';

  @override
  String get fitsAll => 'يناسب كل السيارات';

  @override
  String get addCategoryFirst => 'أضف تصنيفاً أولاً';

  @override
  String get initialQuantity => 'الكمية الحالية في المخزن';

  @override
  String get noLowStock => 'لا توجد منتجات بمخزون منخفض.';

  @override
  String quantityIs(Object count) {
    return 'الكمية: $count';
  }

  @override
  String get pendingChanges => 'تغييرات لم تصل إلى الخادم';

  @override
  String get waitingToSend => 'بانتظار الاتصال';

  @override
  String get discard => 'تجاهل التغيير';

  @override
  String get sendNow => 'إرسال الآن';

  @override
  String get addStock => 'إضافة كمية';

  @override
  String get removeStock => 'خصم كمية';

  @override
  String get quantity => 'الكمية';

  @override
  String get noteOptional => 'ملاحظة (اختياري)';

  @override
  String get savedForLater =>
      'لا يوجد اتصال. حُفظ التغيير وسيُرسل عند عودة الاتصال.';

  @override
  String get lowStockThreshold => 'حد التنبيه';

  @override
  String get movements => 'حركة المخزون';

  @override
  String get noMovements => 'لا توجد حركات بعد.';

  @override
  String stockReason(String reason) {
    String _temp0 = intl.Intl.selectLogic(reason, {
      'initial': 'رصيد افتتاحي',
      'restock': 'إضافة',
      'adjustment': 'تعديل',
      'order_confirmed': 'تأكيد طلب',
      'order_cancelled': 'إلغاء طلب',
      'other': '$reason',
    });
    return '$_temp0';
  }

  @override
  String get newCustomer => 'إنشاء حساب لزبون';

  @override
  String get fullName => 'الاسم الكامل';

  @override
  String get newCustomerNote =>
      'أدخل بيانات الزبون وسيارته، ثم أرسل له الرابط عبر واتساب. يختار كلمة مرور فيجد سيارته وخدماته ورصيده جاهزة.';

  @override
  String get customerExists => 'الرقم مسجل مسبقاً';

  @override
  String get accountExistsMessage =>
      'يوجد حساب بهذا الرقم في التطبيق. الأرقام غير موثقة، فتأكد من هوية العميل قبل استخدامه.';

  @override
  String get customerExistsMessage => 'يوجد سجل لعميل بهذا الرقم.';

  @override
  String get createAnyway => 'إنشاء سجل منفصل';

  @override
  String get searchCustomers => 'ابحث بالاسم أو رقم الهاتف';

  @override
  String get noCustomers => 'لا يوجد عملاء';

  @override
  String get noCustomersMessage => 'لا عملاء يطابقون البحث.';

  @override
  String get noName => 'بدون اسم';

  @override
  String get withoutAccount => 'بدون حساب';

  @override
  String get blocked => 'موقوف';

  @override
  String get passwordRequestsNote =>
      'تأكد من هوية صاحب الرقم قبل إصدار الرمز، ثم أرسله إلى رقمه نفسه.';

  @override
  String get noPasswordRequests => 'لا توجد طلبات';

  @override
  String get codeAlreadyIssued =>
      'صدر رمز لهذا الطلب. إصدار رمز جديد يلغي السابق.';

  @override
  String get issueCode => 'إصدار رمز';

  @override
  String get passwordCode => 'رمز كلمة المرور';

  @override
  String passwordCodeMessage(Object code) {
    return 'رمز تعيين كلمة مرور جديدة في تطبيق مركز الحطاب: $code. لا تشاركه مع أحد.';
  }

  @override
  String get reject => 'رفض';

  @override
  String get recordVisit => 'تسجيل زيارة';

  @override
  String get service => 'الخدمة';

  @override
  String get vehicleOptional => 'السيارة (اختياري)';

  @override
  String get none => 'بدون';

  @override
  String get amountPaid => 'المبلغ المستلم (د.ع)';

  @override
  String get addVehicle => 'إضافة سيارة';

  @override
  String get invitation => 'رابط الحساب';

  @override
  String invitationMessage(String name, String link) {
    return 'مرحبًا $name، جهّز لك مركز الحطاب لخدمة السيارات حسابًا فيه سياراتك وخدماتك. افتح الرابط واختر كلمة مرور:\n$link\nالرابط لك وحدك، فلا تشاركه.';
  }

  @override
  String get invite => 'إرسال رابط الحساب';

  @override
  String get block => 'إيقاف الحساب';

  @override
  String get unblock => 'إلغاء الإيقاف';

  @override
  String get blockMessage =>
      'لن يتمكن العميل من الحجز أو الطلب حتى تلغي الإيقاف.';

  @override
  String greeting(Object name) {
    return 'مرحباً $name، معك مركز الحطاب لخدمة السيارات.';
  }

  @override
  String get loyalty => 'برنامج الولاء';

  @override
  String get punches => 'تبديلات الزيت المحسوبة';

  @override
  String get rewardsAvailable => 'تبديلات مجانية متاحة';

  @override
  String get vehicles => 'السيارات';

  @override
  String get noVehicles => 'لا توجد سيارات مسجلة.';

  @override
  String get serviceHistory => 'سجل الخدمات';

  @override
  String get noRecords => 'لا توجد خدمات مسجلة.';

  @override
  String get voidRecord => 'إبطال السجل';

  @override
  String get voided => 'مُبطل';

  @override
  String get deleteCustomer => 'حذف العميل';

  @override
  String get noOffers => 'لا توجد عروض';

  @override
  String get noOffersMessage => 'أضف عرضاً ليظهر في الصفحة الرئيسية للتطبيق.';

  @override
  String get stopped => 'متوقف';

  @override
  String get expired => 'انتهى';

  @override
  String startsOn(Object date) {
    return 'يبدأ $date';
  }

  @override
  String get showingNow => 'معروض الآن';

  @override
  String get newOffer => 'عرض جديد';

  @override
  String get editOffer => 'تعديل العرض';

  @override
  String get pictureRequired => 'اختر صورة للعرض.';

  @override
  String get choosePicture => 'اختيار صورة';

  @override
  String get titleAr => 'العنوان بالعربية';

  @override
  String get titleEn => 'العنوان بالإنجليزية (اختياري)';

  @override
  String get startsOnLabel => 'أول يوم';

  @override
  String get endsOnLabel => 'آخر يوم (اختياري)';

  @override
  String get opens => 'عند الضغط يفتح';

  @override
  String get product => 'المنتج';

  @override
  String get activeOffer => 'العرض مفعّل';

  @override
  String get date => 'التاريخ';

  @override
  String get ordersCompleted => 'طلبات مكتملة';

  @override
  String get servicesDone => 'خدمات منجزة';

  @override
  String get times => 'المرات';

  @override
  String get count => 'العدد';

  @override
  String get exportCsv => 'تصدير CSV';

  @override
  String get centre => 'معلومات المركز';

  @override
  String get bookingSettings => 'الحجوزات وأوقات العمل';

  @override
  String get delivery => 'التوصيل';

  @override
  String get vehicleNames => 'أنواع السيارات';

  @override
  String get auditLog => 'سجل النشاط';

  @override
  String get whatsappNumber => 'رقم واتساب المركز';

  @override
  String get addressAr => 'العنوان بالعربية';

  @override
  String get addressEn => 'العنوان بالإنجليزية';

  @override
  String get mapLocation => 'موقع المركز';

  @override
  String get mapLocationHelp =>
      'انسخ الإحداثيات من خرائط Google، مثل 33.3152, 44.3661';

  @override
  String get loyaltyCount => 'عدد التبديلات للحصول على تبديل مجاني';

  @override
  String get retentionDays => 'أيام الاحتفاظ بموقع التوصيل';

  @override
  String get retentionHelp => 'تُحسب بعد انتهاء الطلب، ثم يُحذف الموقع';

  @override
  String get workingHours => 'أوقات العمل';

  @override
  String get opensAt => 'وقت الفتح';

  @override
  String get closesAt => 'وقت الإغلاق';

  @override
  String get closed => 'مغلق';

  @override
  String get holidays => 'العطل';

  @override
  String get addHoliday => 'إضافة عطلة';

  @override
  String get noHolidays => 'لا توجد عطل قادمة.';

  @override
  String get holidayNote => 'العطل وتغيير الأوقات لا تلغي الحجوزات الموجودة.';

  @override
  String get from => 'من';

  @override
  String get to => 'إلى';

  @override
  String get capacity => 'عدد السيارات في الوقت نفسه';

  @override
  String get maxPerDay => 'أقصى عدد حجوزات في اليوم (اختياري)';

  @override
  String get emptyMeansNoLimit => 'اتركه فارغاً لعدم وضع حد';

  @override
  String get maxPerCustomer => 'أقصى عدد حجوزات مفتوحة للعميل';

  @override
  String get slotInterval => 'الفاصل بين المواعيد';

  @override
  String get minNotice => 'أقل مدة قبل الموعد (بالدقائق)';

  @override
  String get maxDaysAhead => 'أقصى عدد أيام للحجز المسبق';

  @override
  String get cancelCutoff => 'آخر وقت للإلغاء قبل الموعد (بالدقائق)';

  @override
  String get defaultFee => 'أجرة التوصيل العامة';

  @override
  String get deliverHere => 'التوصيل متاح لهذه المحافظة';

  @override
  String get specialFee => 'أجرة خاصة (اختياري)';

  @override
  String get emptyMeansDefault => 'اتركه فارغاً لاستخدام الأجرة العامة';

  @override
  String get deliveryAvailable => 'خدمة التوصيل متاحة';

  @override
  String get governorates => 'المحافظات';

  @override
  String get noDeliveryHere => 'لا يوجد توصيل';

  @override
  String get addMake => 'إضافة شركة';

  @override
  String get addModel => 'إضافة موديل';

  @override
  String get deleteMake => 'حذف الشركة';

  @override
  String get deleteMakeMessage => 'ستُحذف الشركة وكل موديلاتها نهائياً.';

  @override
  String auditAction(String action) {
    String _temp0 = intl.Intl.selectLogic(action, {
      'insert': 'إضافة',
      'update': 'تعديل',
      'delete': 'حذف',
      'set_booking_status': 'تغيير حالة',
      'complete_booking': 'إنهاء',
      'record_visit': 'تسجيل زيارة',
      'void_service_record': 'إبطال',
      'set_order_status': 'تغيير حالة',
      'set_order_delivery_fee': 'تعديل أجرة التوصيل',
      'create_walk_in_customer': 'إنشاء',
      'set_customer_blocked': 'إيقاف أو تفعيل',
      'create_invitation': 'إنشاء دعوة',
      'redeem_invitation': 'ربط السجل',
      'issue_password_reset': 'إصدار رمز',
      'reject_password_reset': 'رفض',
      'delete_customer': 'حذف',
      'resend_notification': 'إعادة إرسال',
      'announce_offer': 'إشعار بعرض',
      'propose_extra': 'اقتراح عمل إضافي',
      'reschedule_booking': 'تغيير موعد',
      'send_message': 'إرسال إشعار',
      'send_broadcast': 'إرسال إشعار',
      'delete_comment': 'حذف تعليق',
      'other': '$action',
    });
    return '$_temp0';
  }

  @override
  String auditEntity(String entity) {
    String _temp0 = intl.Intl.selectLogic(entity, {
      'app_settings': 'معلومات المركز',
      'admin_users': 'المديرون',
      'vehicle_makes': 'شركات السيارات',
      'vehicle_models': 'موديلات السيارات',
      'service_categories': 'تصنيفات الخدمات',
      'services': 'الخدمات',
      'service_images': 'صور الخدمات',
      'product_categories': 'تصنيفات المنتجات',
      'products': 'المنتجات',
      'product_images': 'صور المنتجات',
      'product_vehicle_compatibility': 'توافق المنتجات',
      'banners': 'العروض',
      'inventory': 'المخزون',
      'booking_settings': 'إعدادات الحجز',
      'business_hours': 'أوقات العمل',
      'holidays': 'العطل',
      'delivery_settings': 'إعدادات التوصيل',
      'governorates': 'المحافظات',
      'bookings': 'الحجوزات',
      'orders': 'الطلبات',
      'service_records': 'سجل الخدمات',
      'profiles': 'العملاء',
      'password_reset_requests': 'طلبات كلمة المرور',
      'notifications': 'الإشعارات',
      'comments': 'التعليقات',
      'customer_levels': 'مستويات الزبائن',
      'coupons': 'الكوبونات',
      'other': '$entity',
    });
    return '$_temp0';
  }

  @override
  String get sentNotifications => 'سجل الإشعارات';

  @override
  String get noNotifications => 'لم تُرسل إشعارات بعد.';

  @override
  String get resend => 'إعادة الإرسال';

  @override
  String pushState(String state) {
    String _temp0 = intl.Intl.selectLogic(state, {
      'queued': 'بانتظار الإرسال',
      'accepted': 'سُلّم لخدمة الإشعارات',
      'delivered': 'وصل إلى الجهاز',
      'failed': 'لم يصل',
      'other': '$state',
    });
    return '$_temp0';
  }

  @override
  String pushError(String code) {
    String _temp0 = intl.Intl.selectLogic(code, {
      'not_subscribed': 'العميل لم يفعّل الإشعارات. يراها داخل التطبيق فقط.',
      'expired': 'انتهى وقت الإشعار قبل إرساله.',
      'no_account': 'لم يعد للعميل حساب.',
      'unreachable': 'تعذر الوصول إلى خدمة الإشعارات.',
      'other': 'رفضته خدمة الإشعارات. ($code)',
    });
    return '$_temp0';
  }

  @override
  String get oldPrice => 'السعر قبل التخفيض (د.ع)';

  @override
  String get oldPriceHelp =>
      'اختياري. يظهر مشطوباً مع نسبة التخفيض. السعر الحالي هو ما يدفعه الزبون.';

  @override
  String get coupons => 'الكوبونات';

  @override
  String get newCoupon => 'كوبون جديد';

  @override
  String get editCoupon => 'تعديل الكوبون';

  @override
  String get noCoupons => 'لا توجد كوبونات';

  @override
  String get noCouponsMessage =>
      'أنشئ رمز خصم يكتبه الزبون عند إتمام طلبه من المتجر.';

  @override
  String get couponCode => 'رمز الكوبون';

  @override
  String get couponCodeHelp =>
      'من 3 إلى 20 حرفاً إنجليزياً أو رقماً، دون مسافات.';

  @override
  String get couponStoreOnly =>
      'يخصم الكوبون من ثمن المنتجات في طلبات المتجر، ولا يشمل رسوم التوصيل ولا حجوزات الخدمات.';

  @override
  String get couponKind => 'نوع الخصم';

  @override
  String get couponPercent => 'نسبة مئوية';

  @override
  String get couponAmount => 'مبلغ ثابت';

  @override
  String get percentOff => 'نسبة الخصم (%)';

  @override
  String get amountOff => 'مبلغ الخصم (د.ع)';

  @override
  String get maxDiscount => 'أعلى خصم (د.ع، اختياري)';

  @override
  String get minSubtotal => 'أقل مبلغ للطلب (د.ع)';

  @override
  String get maxUses => 'عدد الاستخدامات الكلي (اختياري)';

  @override
  String get maxUsesPerCustomer => 'عدد الاستخدامات لكل زبون';

  @override
  String get activeCoupon => 'الكوبون مفعّل';

  @override
  String get usedUp => 'نفد';

  @override
  String get oilDays => 'مدة تذكير تبديل الزيت (أيام)';

  @override
  String get oilDaysHelp =>
      'يُنشأ التذكير تلقائياً بعد كل تبديل زيت، ويستطيع الزبون تغيير تاريخه.';

  @override
  String get discountEnds => 'آخر يوم للتخفيض (اختياري)';

  @override
  String get discountEndsHelp =>
      'يرى الزبون عدّاً تنازلياً، ويعود السعر القديم وحده بعد نهاية هذا اليوم.';

  @override
  String get reviews => 'التقييمات';

  @override
  String get noReviews => 'لا توجد تقييمات بعد';

  @override
  String get noReviewsMessage =>
      'يقيّم الزبون بعد اكتمال الحجز أو الطلب، ويظهر رأيه هنا.';

  @override
  String get openBooking => 'فتح الحجز';

  @override
  String get openOrder => 'فتح الطلب';

  @override
  String get customerReview => 'تقييم الزبون';

  @override
  String couponUses(Object count, Object max) {
    return 'استُخدم $count من $max';
  }

  @override
  String couponUsesOpen(Object count) {
    return 'استُخدم $count';
  }

  @override
  String ratingOf(Object count) {
    return '$count من 5';
  }

  @override
  String get descriptionHelp =>
      'ابدأ السطر بشرطة - ليظهر ضمن قائمة «تشمل الخدمة».';

  @override
  String version(String version) {
    return 'الإصدار $version';
  }

  @override
  String get open => 'فتح';

  @override
  String get comments => 'التعليقات';

  @override
  String get closedTitle => 'هذا القسم غير متاح لك';

  @override
  String get closedMessage => 'اطلب من مالك المركز إضافته إلى صلاحياتك.';

  @override
  String get alerts => 'الإشعارات';

  @override
  String alertsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'الإشعارات: $count غير مقروء',
      zero: 'الإشعارات',
    );
    return '$_temp0';
  }

  @override
  String get noAlerts => 'لا توجد إشعارات';

  @override
  String get noAlertsMessage =>
      'تظهر هنا الحجوزات والطلبات والتعليقات الجديدة.';

  @override
  String get alertsOnPhone =>
      'لتصلك هذه الإشعارات على هاتفك واللوحة مغلقة: افتح تطبيق الزبائن، وسجّل الدخول بحسابك هذا نفسه، ووافق على الإشعارات.';

  @override
  String get lockedTitle => 'اللوحة مقفلة';

  @override
  String get lockedMessage =>
      'لم تُستخدم اللوحة منذ مدة. اكتب رمز تطبيق المصادقة للمتابعة من حيث توقفت.';

  @override
  String get security => 'الأمان والأجهزة';

  @override
  String get lockAfter => 'القفل التلقائي';

  @override
  String get lockHelp =>
      'تُقفل اللوحة على هذا الجهاز إذا لم تُستخدم خلال هذه المدة، وتُفتح برمز المصادقة.';

  @override
  String minutes(String count) {
    return '$count دقيقة';
  }

  @override
  String get devices => 'الأجهزة المسجّل عليها حسابك';

  @override
  String get devicesHelp =>
      'إن رأيت جهازًا لا تعرفه فأنهِ جلسته وغيّر كلمة المرور.';

  @override
  String get endOthers => 'تسجيل الخروج من كل الأجهزة الأخرى';

  @override
  String get endedOthers => 'سُجّل الخروج من الأجهزة الأخرى.';

  @override
  String get thisDevice => 'هذا الجهاز';

  @override
  String get endSession => 'تسجيل الخروج';

  @override
  String signedInAt(String time) {
    return 'سجّل الدخول: $time';
  }

  @override
  String lastSeen(String time) {
    return 'آخر استخدام: $time';
  }

  @override
  String get commentsEverywhere => 'التعليقات مفتوحة في كل الخدمات والمنتجات';

  @override
  String get takesComments => 'يستقبل التعليقات';

  @override
  String get noComments => 'لا توجد تعليقات بعد';

  @override
  String get noCommentsMessage =>
      'يظهر هنا ما يكتبه الزبائن على الخدمات والمنتجات.';

  @override
  String get reply => 'رد';

  @override
  String get replyText => 'ردك باسم المركز';

  @override
  String get send => 'إرسال';

  @override
  String get deleteComment => 'حذف التعليق';

  @override
  String get deleteCommentMessage => 'سيُحذف التعليق وكل الردود عليه.';

  @override
  String get centreReply => 'رد المركز';

  @override
  String get closeComments => 'إغلاق تعليقاته';

  @override
  String get openComments => 'فتح تعليقاته';

  @override
  String get rejectBooking => 'رفض';

  @override
  String get moveBooking => 'تغيير الموعد';

  @override
  String get moved => 'تغيّر الموعد';

  @override
  String get reasonFull => 'الموعد ممتلئ';

  @override
  String get reasonClosed => 'المركز مغلق في هذا الوقت';

  @override
  String get reasonParts => 'القطعة غير متوفرة';

  @override
  String get reasonStock => 'المنتج نفد';

  @override
  String get reasonArea => 'لا نوصل إلى هذه المنطقة';

  @override
  String get reasonNoAnswer => 'لم نتمكن من التواصل معك';

  @override
  String get chooseTime => 'اختر الوقت';

  @override
  String get noFreeTimes => 'لا أوقات فارغة في هذا اليوم.';

  @override
  String get freeHour => 'فارغ';

  @override
  String get extras => 'أعمال إضافية';

  @override
  String get addExtra => 'عمل إضافي بموافقة الزبون';

  @override
  String get askCustomer => 'إرسال للزبون';

  @override
  String get extraHelp =>
      'يصل السعر إلى الزبون فيوافق أو يرفض من هاتفه. عند إنهاء الحجز يُسجَّل ما وافق عليه.';

  @override
  String get extraName => 'العمل المطلوب';

  @override
  String extraStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'waiting': 'بانتظار رد الزبون',
      'accepted': 'وافق الزبون',
      'declined': 'رفض الزبون',
      'withdrawn': 'سُحب',
      'other': '$status',
    });
    return '$_temp0';
  }

  @override
  String get extraWaiting => 'عمل إضافي بانتظار رد الزبون';

  @override
  String get withdraw => 'سحب';

  @override
  String get customerCreated => 'أُنشئ حساب الزبون. أكمل الباقي.';

  @override
  String get withCar => 'إضافة سيارته';

  @override
  String get withService => 'تسجيل خدمة تمت له';

  @override
  String get createAndSend => 'إنشاء الحساب وإرسال الرابط';

  @override
  String get level => 'المستوى (الزيارات)';

  @override
  String levelName(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'silver': 'فضي',
      'gold': 'ذهبي',
      'diamond': 'ماسي',
      'other': '$level',
    });
    return '$_temp0';
  }

  @override
  String get levels => 'مستويات الزبائن';

  @override
  String get levelsHelp =>
      'يرتفع مستوى الزبون بعدد زياراته، ويرى المزايا التي تكتبها هنا.';

  @override
  String get levelVisits => 'يبدأ من عدد الزيارات';

  @override
  String get perksAr => 'المزايا بالعربية (اختياري)';

  @override
  String get perksEn => 'المزايا بالإنجليزية (اختياري)';

  @override
  String get sendMessage => 'إرسال إشعار';

  @override
  String get broadcasts => 'إشعارات الزبائن';

  @override
  String get noBroadcasts => 'لم تُرسل إشعارات بعد';

  @override
  String get noBroadcastsMessage =>
      'أرسل تحية أو عرضًا أو منتجًا أو خدمة إلى كل زبائنك أو إلى فئة منهم.';

  @override
  String get notifyAbout => 'إرسال إشعار للزبائن';

  @override
  String broadcastKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'greeting': 'تحية أو إعلان',
      'offer': 'عرض',
      'product': 'منتج',
      'service': 'خدمة',
      'other': '$kind',
    });
    return '$_temp0';
  }

  @override
  String get offer => 'العرض';

  @override
  String get offerNotShowing => 'لا يظهر الآن';

  @override
  String get kindTitle => 'عن ماذا؟';

  @override
  String get audienceTitle => 'إلى من؟';

  @override
  String audienceGroup(String group) {
    String _temp0 = intl.Intl.selectLogic(group, {
      'all': 'كل الزبائن',
      'make': 'أصحاب نوع سيارة',
      'level': 'حسب المستوى',
      'away': 'لم يزرنا منذ مدة',
      'newcomers': 'لم يزرنا بعد',
      'people': 'زبائن أختارهم',
      'other': '$group',
    });
    return '$_temp0';
  }

  @override
  String audienceMake(Object make) {
    return 'أصحاب سيارات $make';
  }

  @override
  String audienceLevel(Object level) {
    return 'المستوى $level';
  }

  @override
  String get customerLevel => 'المستوى';

  @override
  String audienceAway(int days) {
    return 'لم يزرنا منذ $days يومًا';
  }

  @override
  String get awayFor => 'آخر زيارة قبل أكثر من';

  @override
  String daysCount(int days) {
    return '$days يومًا';
  }

  @override
  String audiencePeople(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count زبونًا',
      few: '$count زبائن',
      two: 'زبونان',
      one: 'زبون واحد',
    );
    return '$_temp0';
  }

  @override
  String get choosePeople => 'اختيار الزبائن';

  @override
  String get peopleHelp => 'حتى 20 زبونًا ممن لديهم حساب في التطبيق.';

  @override
  String previewCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يصل إلى $count زبونًا.',
      few: 'يصل إلى $count زبائن.',
      two: 'يصل إلى زبونين.',
      one: 'يصل إلى زبون واحد.',
      zero: 'لا يصل إلى أحد حاليًا.',
    );
    return '$_temp0';
  }

  @override
  String previewNotAgreed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count زبونًا لم يوافقوا على إشعارات العروض، فلا يصلهم.',
      few: '$count زبائن لم يوافقوا على إشعارات العروض، فلا يصلهم.',
      two: 'زبونان لم يوافقا على إشعارات العروض، فلا يصلهما.',
      one: 'زبون واحد لم يوافق على إشعارات العروض، فلا يصله.',
    );
    return '$_temp0';
  }

  @override
  String readBy(int read, int all) {
    return 'قرأه $read من $all';
  }

  @override
  String get ideas => 'أفكار جاهزة';

  @override
  String get ideaFridayTitle => 'جمعة مباركة';

  @override
  String get ideaFridayBody => 'مركز الحطاب يتمنى لكم جمعة طيبة مباركة.';

  @override
  String get ideaEidTitle => 'عيد مبارك';

  @override
  String get ideaEidBody => 'كل عام وأنتم بخير من أسرة مركز الحطاب.';

  @override
  String get ideaThanksTitle => 'شكرًا لثقتكم';

  @override
  String get ideaThanksBody =>
      'سعداء بخدمتكم في مركز الحطاب، وننتظر زيارتكم القادمة.';

  @override
  String productPitch(Object price) {
    return 'السعر $price. اضغط لمشاهدة المنتج وطلبه.';
  }

  @override
  String servicePitch(Object price) {
    return 'السعر $price. اضغط لمشاهدة الخدمة وحجز موعدك.';
  }

  @override
  String get newOfferTitle => 'عرض جديد';

  @override
  String get messageTitle => 'العنوان';

  @override
  String get messageBody => 'النص';

  @override
  String get messageHelp =>
      'يظهر داخل تطبيق الزبون دائمًا، ويصل إلى هاتفه إن كان قد فعّل الإشعارات.';

  @override
  String messageSent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'أُرسل إلى $count زبونًا.',
      few: 'أُرسل إلى $count زبائن.',
      two: 'أُرسل إلى زبونين.',
      one: 'أُرسل إلى زبون واحد.',
      zero: 'لا يوجد زبائن يستلمونه.',
    );
    return '$_temp0';
  }

  @override
  String get staff => 'الموظفون';

  @override
  String get newStaff => 'إضافة موظف';

  @override
  String get newStaffHelp =>
      'يسجّل الموظف حسابًا في تطبيق الزبائن أولًا، ثم أضف رقمه هنا. عند أول دخول إلى اللوحة يربط تطبيق المصادقة.';

  @override
  String get staffMay => 'يستطيع استخدام';

  @override
  String staffArea(String area) {
    String _temp0 = intl.Intl.selectLogic(area, {
      'bookings': 'الحجوزات',
      'orders': 'الطلبات',
      'customers': 'العملاء',
      'catalog': 'الخدمات والمنتجات والمخزون',
      'offers': 'العروض والإشعارات',
      'comments': 'التعليقات والتقييمات',
      'reports': 'التقارير والإيرادات',
      'settings': 'إعدادات المركز',
      'other': '$area',
    });
    return '$_temp0';
  }

  @override
  String get staffActive => 'يستطيع الدخول';

  @override
  String get editStaff => 'تعديل الصلاحيات';

  @override
  String get removeStaff => 'إزالة';

  @override
  String get removeStaffMessage =>
      'لن يستطيع فتح اللوحة، ويبقى حسابه في تطبيق الزبائن.';

  @override
  String get owner => 'مالك';

  @override
  String get ownerMay => 'كل الأقسام، والموظفون، وسجل النشاط';

  @override
  String auditField(String field) {
    String _temp0 = intl.Intl.selectLogic(field, {
      'name_ar': 'الاسم بالعربية',
      'name_en': 'الاسم بالإنجليزية',
      'title_ar': 'العنوان بالعربية',
      'title_en': 'العنوان بالإنجليزية',
      'description_ar': 'الوصف بالعربية',
      'description_en': 'الوصف بالإنجليزية',
      'price': 'السعر',
      'old_price': 'السعر القديم',
      'discount_ends_at': 'نهاية التخفيض',
      'is_active': 'مفعّل',
      'is_featured': 'مميز',
      'is_bookable': 'قابل للحجز',
      'status': 'الحالة',
      'starts_at': 'الموعد',
      'ends_at': 'النهاية',
      'quantity': 'الكمية',
      'low_stock_threshold': 'حد التنبيه',
      'sort_order': 'الترتيب',
      'comments_open': 'التعليقات مفتوحة',
      'comments_enabled': 'التعليقات مفتوحة للكل',
      'permissions': 'الصلاحيات',
      'delivery_fee': 'أجرة التوصيل',
      'whatsapp_phone': 'رقم واتساب',
      'about_ar': 'عن المركز بالعربية',
      'about_en': 'عن المركز بالإنجليزية',
      'referral_amount': 'قيمة كوبون الدعوة',
      'min_visits': 'عدد الزيارات',
      'perks_ar': 'المزايا بالعربية',
      'perks_en': 'المزايا بالإنجليزية',
      'duration_minutes': 'المدة',
      'category_id': 'التصنيف',
      'is_blocked': 'موقوف',
      'other': '$field',
    });
    return '$_temp0';
  }

  @override
  String get aboutAr => 'نبذة عن المركز بالعربية';

  @override
  String get aboutEn => 'نبذة عن المركز بالإنجليزية';

  @override
  String get aboutHelp => 'تظهر في صفحة «عن المركز» في تطبيق الزبائن.';

  @override
  String get referralAmount => 'كوبون دعوة صديق (د.ع)';

  @override
  String get referralHelp =>
      'يحصل الزبون وصديقه على هذا الخصم بعد أول خدمة للصديق. اتركه فارغًا لإيقاف الدعوات.';

  @override
  String get referralDays => 'صلاحية كوبون الدعوة (أيام)';
}
