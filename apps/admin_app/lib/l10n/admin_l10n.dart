import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'admin_l10n_ar.dart';
import 'admin_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AdminL10n
/// returned by `AdminL10n.of(context)`.
///
/// Applications need to include `AdminL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/admin_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AdminL10n.localizationsDelegates,
///   supportedLocales: AdminL10n.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AdminL10n.supportedLocales
/// property.
abstract class AdminL10n {
  AdminL10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AdminL10n of(BuildContext context) {
    return Localizations.of<AdminL10n>(context, AdminL10n)!;
  }

  static const LocalizationsDelegate<AdminL10n> delegate = _AdminL10nDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In ar, this message translates to:
  /// **'إدارة الحطاب'**
  String get appTitle;

  /// No description provided for @dashboard.
  ///
  /// In ar, this message translates to:
  /// **'لوحة المتابعة'**
  String get dashboard;

  /// No description provided for @bookings.
  ///
  /// In ar, this message translates to:
  /// **'الحجوزات'**
  String get bookings;

  /// No description provided for @orders.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات'**
  String get orders;

  /// No description provided for @services.
  ///
  /// In ar, this message translates to:
  /// **'الخدمات'**
  String get services;

  /// No description provided for @products.
  ///
  /// In ar, this message translates to:
  /// **'المنتجات'**
  String get products;

  /// No description provided for @inventory.
  ///
  /// In ar, this message translates to:
  /// **'المخزون'**
  String get inventory;

  /// No description provided for @customers.
  ///
  /// In ar, this message translates to:
  /// **'العملاء'**
  String get customers;

  /// No description provided for @offers.
  ///
  /// In ar, this message translates to:
  /// **'العروض'**
  String get offers;

  /// No description provided for @reports.
  ///
  /// In ar, this message translates to:
  /// **'التقارير'**
  String get reports;

  /// No description provided for @reason.
  ///
  /// In ar, this message translates to:
  /// **'السبب'**
  String get reason;

  /// No description provided for @numberBetween.
  ///
  /// In ar, this message translates to:
  /// **'اكتب رقماً بين {min} و{max}'**
  String numberBetween(Object min, Object max);

  /// No description provided for @codeSendOnly.
  ///
  /// In ar, this message translates to:
  /// **'أرسل الرمز إلى هذا الرقم فقط: {phone}'**
  String codeSendOnly(Object phone);

  /// No description provided for @validUntil.
  ///
  /// In ar, this message translates to:
  /// **'صالح حتى {time}'**
  String validUntil(Object time);

  /// No description provided for @sendWhatsApp.
  ///
  /// In ar, this message translates to:
  /// **'إرسال عبر واتساب'**
  String get sendWhatsApp;

  /// No description provided for @makeMainPicture.
  ///
  /// In ar, this message translates to:
  /// **'اجعلها الصورة الرئيسية'**
  String get makeMainPicture;

  /// No description provided for @addPicture.
  ///
  /// In ar, this message translates to:
  /// **'إضافة صورة'**
  String get addPicture;

  /// No description provided for @rewardFound.
  ///
  /// In ar, this message translates to:
  /// **'لدى العميل تبديل زيت مجاني'**
  String get rewardFound;

  /// No description provided for @rewardFoundMessage.
  ///
  /// In ar, this message translates to:
  /// **'هل يُستخدم التبديل المجاني الآن أم يُحفظ لزيارة أخرى؟'**
  String get rewardFoundMessage;

  /// No description provided for @rewardKeep.
  ///
  /// In ar, this message translates to:
  /// **'حفظه لزيارة أخرى'**
  String get rewardKeep;

  /// No description provided for @rewardUse.
  ///
  /// In ar, this message translates to:
  /// **'استخدام التبديل المجاني'**
  String get rewardUse;

  /// No description provided for @hidden.
  ///
  /// In ar, this message translates to:
  /// **'مخفي'**
  String get hidden;

  /// No description provided for @notFound.
  ///
  /// In ar, this message translates to:
  /// **'هذا العنصر غير موجود أو حُذف.'**
  String get notFound;

  /// No description provided for @deniedTitle.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحساب ليس حساب إدارة'**
  String get deniedTitle;

  /// No description provided for @deniedMessage.
  ///
  /// In ar, this message translates to:
  /// **'يفعّل مالك النظام صلاحية الإدارة من قاعدة البيانات. سجّل الدخول بحساب آخر أو اطلب التفعيل.'**
  String get deniedMessage;

  /// No description provided for @codePrompt.
  ///
  /// In ar, this message translates to:
  /// **'افتح تطبيق المصادقة واكتب الرمز الظاهر فيه.'**
  String get codePrompt;

  /// No description provided for @authenticatorCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز المصادقة'**
  String get authenticatorCode;

  /// No description provided for @sixDigits.
  ///
  /// In ar, this message translates to:
  /// **'الرمز من 6 أرقام'**
  String get sixDigits;

  /// No description provided for @confirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get confirm;

  /// No description provided for @enrolIntro.
  ///
  /// In ar, this message translates to:
  /// **'لوحة الإدارة تحتاج خطوة تحقق ثانية. ثبّت تطبيق مصادقة مثل Google Authenticator على هاتفك ثم ابدأ.'**
  String get enrolIntro;

  /// No description provided for @enrolStart.
  ///
  /// In ar, this message translates to:
  /// **'بدء الإعداد'**
  String get enrolStart;

  /// No description provided for @enrolQr.
  ///
  /// In ar, this message translates to:
  /// **'امسح هذا الرمز بتطبيق المصادقة، ثم اكتب الرقم الذي يظهر.'**
  String get enrolQr;

  /// No description provided for @enrolByHand.
  ///
  /// In ar, this message translates to:
  /// **'أو أدخل هذا المفتاح يدوياً'**
  String get enrolByHand;

  /// No description provided for @today.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get today;

  /// No description provided for @last7Days.
  ///
  /// In ar, this message translates to:
  /// **'آخر 7 أيام'**
  String get last7Days;

  /// No description provided for @last30Days.
  ///
  /// In ar, this message translates to:
  /// **'آخر 30 يوماً'**
  String get last30Days;

  /// No description provided for @customPeriod.
  ///
  /// In ar, this message translates to:
  /// **'فترة مخصصة'**
  String get customPeriod;

  /// No description provided for @periodTooLong.
  ///
  /// In ar, this message translates to:
  /// **'أقصى فترة سنة واحدة.'**
  String get periodTooLong;

  /// No description provided for @topProducts.
  ///
  /// In ar, this message translates to:
  /// **'المنتجات الأكثر مبيعاً'**
  String get topProducts;

  /// No description provided for @topServices.
  ///
  /// In ar, this message translates to:
  /// **'الخدمات الأكثر طلباً'**
  String get topServices;

  /// No description provided for @waitingOrders.
  ///
  /// In ar, this message translates to:
  /// **'طلبات بانتظار التأكيد'**
  String get waitingOrders;

  /// No description provided for @waitingBookings.
  ///
  /// In ar, this message translates to:
  /// **'حجوزات بانتظار التأكيد'**
  String get waitingBookings;

  /// No description provided for @nothingWaiting.
  ///
  /// In ar, this message translates to:
  /// **'لا شيء بانتظارك.'**
  String get nothingWaiting;

  /// No description provided for @lowStock.
  ///
  /// In ar, this message translates to:
  /// **'مخزون منخفض'**
  String get lowStock;

  /// No description provided for @low.
  ///
  /// In ar, this message translates to:
  /// **'منخفض'**
  String get low;

  /// No description provided for @passwordRequests.
  ///
  /// In ar, this message translates to:
  /// **'طلبات كلمة المرور'**
  String get passwordRequests;

  /// No description provided for @revenue.
  ///
  /// In ar, this message translates to:
  /// **'الإيرادات'**
  String get revenue;

  /// No description provided for @revenueProducts.
  ///
  /// In ar, this message translates to:
  /// **'المنتجات'**
  String get revenueProducts;

  /// No description provided for @revenueServices.
  ///
  /// In ar, this message translates to:
  /// **'الخدمات'**
  String get revenueServices;

  /// No description provided for @revenueNote.
  ///
  /// In ar, this message translates to:
  /// **'الإيرادات هي المبالغ المستلمة من الطلبات والخدمات المكتملة، وليست الأرباح.'**
  String get revenueNote;

  /// No description provided for @noneInPeriod.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد بيانات في هذه الفترة.'**
  String get noneInPeriod;

  /// No description provided for @newCustomers.
  ///
  /// In ar, this message translates to:
  /// **'عملاء جدد'**
  String get newCustomers;

  /// No description provided for @totalCustomers.
  ///
  /// In ar, this message translates to:
  /// **'كل العملاء'**
  String get totalCustomers;

  /// No description provided for @deletedCustomer.
  ///
  /// In ar, this message translates to:
  /// **'عميل محذوف'**
  String get deletedCustomer;

  /// No description provided for @waiting.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار التأكيد'**
  String get waiting;

  /// No description provided for @day.
  ///
  /// In ar, this message translates to:
  /// **'يوم'**
  String get day;

  /// No description provided for @week.
  ///
  /// In ar, this message translates to:
  /// **'أسبوع'**
  String get week;

  /// No description provided for @month.
  ///
  /// In ar, this message translates to:
  /// **'شهر'**
  String get month;

  /// No description provided for @monthHint.
  ///
  /// In ar, this message translates to:
  /// **'الرقم هو عدد الحجوزات. اضغط على اليوم لعرضها.'**
  String get monthHint;

  /// No description provided for @bookingCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا حجوزات} =1{حجز واحد} =2{حجزان} few{{count} حجوزات} other{{count} حجزاً}}'**
  String bookingCount(int count);

  /// No description provided for @noBookings.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حجوزات'**
  String get noBookings;

  /// No description provided for @noBookingsMessage.
  ///
  /// In ar, this message translates to:
  /// **'لا حجوزات في هذه الفترة.'**
  String get noBookingsMessage;

  /// No description provided for @bookingNumber.
  ///
  /// In ar, this message translates to:
  /// **'حجز رقم {number}'**
  String bookingNumber(Object number);

  /// No description provided for @customerNote.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة العميل'**
  String get customerNote;

  /// No description provided for @bookingMessage.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً، بخصوص حجزك رقم {number} في مركز الحطاب بتاريخ {time}. الحالة: {status}.'**
  String bookingMessage(Object number, Object time, Object status);

  /// No description provided for @priceFrom.
  ///
  /// In ar, this message translates to:
  /// **'يبدأ من {price}'**
  String priceFrom(Object price);

  /// No description provided for @rewardRequested.
  ///
  /// In ar, this message translates to:
  /// **'طلب استخدام التبديل المجاني'**
  String get rewardRequested;

  /// No description provided for @confirmBooking.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الحجز'**
  String get confirmBooking;

  /// No description provided for @startWork.
  ///
  /// In ar, this message translates to:
  /// **'بدء العمل'**
  String get startWork;

  /// No description provided for @completeBooking.
  ///
  /// In ar, this message translates to:
  /// **'إنهاء الحجز'**
  String get completeBooking;

  /// No description provided for @completeIntro.
  ///
  /// In ar, this message translates to:
  /// **'اكتب المبلغ المستلم عن كل خدمة.'**
  String get completeIntro;

  /// No description provided for @cancelBooking.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الحجز'**
  String get cancelBooking;

  /// No description provided for @history.
  ///
  /// In ar, this message translates to:
  /// **'سجل الحالات'**
  String get history;

  /// No description provided for @call.
  ///
  /// In ar, this message translates to:
  /// **'اتصال'**
  String get call;

  /// No description provided for @openCustomer.
  ///
  /// In ar, this message translates to:
  /// **'فتح ملف العميل'**
  String get openCustomer;

  /// No description provided for @orderNumber.
  ///
  /// In ar, this message translates to:
  /// **'طلب رقم {number}'**
  String orderNumber(Object number);

  /// No description provided for @active.
  ///
  /// In ar, this message translates to:
  /// **'قيد التنفيذ'**
  String get active;

  /// No description provided for @ended.
  ///
  /// In ar, this message translates to:
  /// **'منتهية'**
  String get ended;

  /// No description provided for @all.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get all;

  /// No description provided for @noOrders.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات'**
  String get noOrders;

  /// No description provided for @noOrdersMessage.
  ///
  /// In ar, this message translates to:
  /// **'لا طلبات ضمن هذا التصنيف.'**
  String get noOrdersMessage;

  /// No description provided for @invoice.
  ///
  /// In ar, this message translates to:
  /// **'الفاتورة'**
  String get invoice;

  /// No description provided for @notEnoughStock.
  ///
  /// In ar, this message translates to:
  /// **'المخزون لا يكفي'**
  String get notEnoughStock;

  /// No description provided for @notEnoughStockMessage.
  ///
  /// In ar, this message translates to:
  /// **'لم يتغير الطلب. أضف الكمية الناقصة إلى المخزون أو ارفض الطلب.'**
  String get notEnoughStockMessage;

  /// No description provided for @neededOfAvailable.
  ///
  /// In ar, this message translates to:
  /// **'المطلوب {needed}، المتوفر {available}'**
  String neededOfAvailable(Object needed, Object available);

  /// No description provided for @editDeliveryFee.
  ///
  /// In ar, this message translates to:
  /// **'تعديل أجرة التوصيل'**
  String get editDeliveryFee;

  /// No description provided for @confirmOrder.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد الطلب'**
  String get confirmOrder;

  /// No description provided for @markReady.
  ///
  /// In ar, this message translates to:
  /// **'جاهز للاستلام'**
  String get markReady;

  /// No description provided for @markOut.
  ///
  /// In ar, this message translates to:
  /// **'خرج للتوصيل'**
  String get markOut;

  /// No description provided for @markCompleted.
  ///
  /// In ar, this message translates to:
  /// **'تم التسليم'**
  String get markCompleted;

  /// No description provided for @orderMessage.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً، بخصوص طلبك رقم {number} من مركز الحطاب بمبلغ {total}. الحالة: {status}.'**
  String orderMessage(Object number, Object total, Object status);

  /// No description provided for @rejectOrder.
  ///
  /// In ar, this message translates to:
  /// **'رفض الطلب'**
  String get rejectOrder;

  /// No description provided for @cancelOrder.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الطلب'**
  String get cancelOrder;

  /// No description provided for @locationRemoved.
  ///
  /// In ar, this message translates to:
  /// **'حُذف موقع التوصيل بعد انتهاء مدة الاحتفاظ به.'**
  String get locationRemoved;

  /// No description provided for @openMap.
  ///
  /// In ar, this message translates to:
  /// **'فتح الموقع في الخريطة'**
  String get openMap;

  /// No description provided for @print.
  ///
  /// In ar, this message translates to:
  /// **'طباعة'**
  String get print;

  /// No description provided for @shareInvoice.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة الفاتورة'**
  String get shareInvoice;

  /// No description provided for @customer.
  ///
  /// In ar, this message translates to:
  /// **'العميل'**
  String get customer;

  /// No description provided for @receiving.
  ///
  /// In ar, this message translates to:
  /// **'الاستلام'**
  String get receiving;

  /// No description provided for @category.
  ///
  /// In ar, this message translates to:
  /// **'التصنيف'**
  String get category;

  /// No description provided for @categories.
  ///
  /// In ar, this message translates to:
  /// **'التصنيفات'**
  String get categories;

  /// No description provided for @nameAr.
  ///
  /// In ar, this message translates to:
  /// **'الاسم بالعربية'**
  String get nameAr;

  /// No description provided for @nameEn.
  ///
  /// In ar, this message translates to:
  /// **'الاسم بالإنجليزية (اختياري)'**
  String get nameEn;

  /// No description provided for @visible.
  ///
  /// In ar, this message translates to:
  /// **'ظاهر للعملاء'**
  String get visible;

  /// No description provided for @categoryEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد خدمات في هذا التصنيف.'**
  String get categoryEmpty;

  /// No description provided for @newService.
  ///
  /// In ar, this message translates to:
  /// **'خدمة جديدة'**
  String get newService;

  /// No description provided for @editService.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الخدمة'**
  String get editService;

  /// No description provided for @deleteForever.
  ///
  /// In ar, this message translates to:
  /// **'سيُحذف نهائياً ولا يمكن التراجع.'**
  String get deleteForever;

  /// No description provided for @descriptionAr.
  ///
  /// In ar, this message translates to:
  /// **'الوصف بالعربية'**
  String get descriptionAr;

  /// No description provided for @descriptionEn.
  ///
  /// In ar, this message translates to:
  /// **'الوصف بالإنجليزية (اختياري)'**
  String get descriptionEn;

  /// No description provided for @price.
  ///
  /// In ar, this message translates to:
  /// **'السعر (د.ع)'**
  String get price;

  /// No description provided for @priceIsStarting.
  ///
  /// In ar, this message translates to:
  /// **'السعر يبدأ من هذا المبلغ'**
  String get priceIsStarting;

  /// No description provided for @durationMinutes.
  ///
  /// In ar, this message translates to:
  /// **'المدة بالدقائق'**
  String get durationMinutes;

  /// No description provided for @sortOrder.
  ///
  /// In ar, this message translates to:
  /// **'الترتيب'**
  String get sortOrder;

  /// No description provided for @sortOrderHelp.
  ///
  /// In ar, this message translates to:
  /// **'الرقم الأصغر يظهر أولاً'**
  String get sortOrderHelp;

  /// No description provided for @countsForLoyalty.
  ///
  /// In ar, this message translates to:
  /// **'تُحسب ضمن برنامج الولاء (تبديل زيت)'**
  String get countsForLoyalty;

  /// No description provided for @bookable.
  ///
  /// In ar, this message translates to:
  /// **'يمكن حجزها من التطبيق'**
  String get bookable;

  /// No description provided for @noProducts.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد منتجات'**
  String get noProducts;

  /// No description provided for @noProductsMessage.
  ///
  /// In ar, this message translates to:
  /// **'لا منتجات تطابق البحث، أو لم تُضف منتجات بعد.'**
  String get noProductsMessage;

  /// No description provided for @featured.
  ///
  /// In ar, this message translates to:
  /// **'منتج مميز'**
  String get featured;

  /// No description provided for @noCategories.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تصنيفات بعد.'**
  String get noCategories;

  /// No description provided for @newProduct.
  ///
  /// In ar, this message translates to:
  /// **'منتج جديد'**
  String get newProduct;

  /// No description provided for @editProduct.
  ///
  /// In ar, this message translates to:
  /// **'تعديل المنتج'**
  String get editProduct;

  /// No description provided for @addSpec.
  ///
  /// In ar, this message translates to:
  /// **'إضافة مواصفة'**
  String get addSpec;

  /// No description provided for @specLabelAr.
  ///
  /// In ar, this message translates to:
  /// **'المواصفة بالعربية'**
  String get specLabelAr;

  /// No description provided for @specValueAr.
  ///
  /// In ar, this message translates to:
  /// **'القيمة بالعربية'**
  String get specValueAr;

  /// No description provided for @specLabelEn.
  ///
  /// In ar, this message translates to:
  /// **'المواصفة بالإنجليزية (اختياري)'**
  String get specLabelEn;

  /// No description provided for @specValueEn.
  ///
  /// In ar, this message translates to:
  /// **'القيمة بالإنجليزية (اختياري)'**
  String get specValueEn;

  /// No description provided for @specs.
  ///
  /// In ar, this message translates to:
  /// **'المواصفات'**
  String get specs;

  /// No description provided for @addFit.
  ///
  /// In ar, this message translates to:
  /// **'إضافة سيارة متوافقة'**
  String get addFit;

  /// No description provided for @allModels.
  ///
  /// In ar, this message translates to:
  /// **'كل الموديلات'**
  String get allModels;

  /// No description provided for @yearFrom.
  ///
  /// In ar, this message translates to:
  /// **'من سنة (اختياري)'**
  String get yearFrom;

  /// No description provided for @yearTo.
  ///
  /// In ar, this message translates to:
  /// **'إلى سنة (اختياري)'**
  String get yearTo;

  /// No description provided for @fits.
  ///
  /// In ar, this message translates to:
  /// **'السيارات المتوافقة'**
  String get fits;

  /// No description provided for @fitsAll.
  ///
  /// In ar, this message translates to:
  /// **'يناسب كل السيارات'**
  String get fitsAll;

  /// No description provided for @addCategoryFirst.
  ///
  /// In ar, this message translates to:
  /// **'أضف تصنيفاً أولاً'**
  String get addCategoryFirst;

  /// No description provided for @initialQuantity.
  ///
  /// In ar, this message translates to:
  /// **'الكمية الحالية في المخزن'**
  String get initialQuantity;

  /// No description provided for @noLowStock.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد منتجات بمخزون منخفض.'**
  String get noLowStock;

  /// No description provided for @quantityIs.
  ///
  /// In ar, this message translates to:
  /// **'الكمية: {count}'**
  String quantityIs(Object count);

  /// No description provided for @pendingChanges.
  ///
  /// In ar, this message translates to:
  /// **'تغييرات لم تصل إلى الخادم'**
  String get pendingChanges;

  /// No description provided for @waitingToSend.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار الاتصال'**
  String get waitingToSend;

  /// No description provided for @discard.
  ///
  /// In ar, this message translates to:
  /// **'تجاهل التغيير'**
  String get discard;

  /// No description provided for @sendNow.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الآن'**
  String get sendNow;

  /// No description provided for @addStock.
  ///
  /// In ar, this message translates to:
  /// **'إضافة كمية'**
  String get addStock;

  /// No description provided for @removeStock.
  ///
  /// In ar, this message translates to:
  /// **'خصم كمية'**
  String get removeStock;

  /// No description provided for @quantity.
  ///
  /// In ar, this message translates to:
  /// **'الكمية'**
  String get quantity;

  /// No description provided for @noteOptional.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظة (اختياري)'**
  String get noteOptional;

  /// No description provided for @savedForLater.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال. حُفظ التغيير وسيُرسل عند عودة الاتصال.'**
  String get savedForLater;

  /// No description provided for @lowStockThreshold.
  ///
  /// In ar, this message translates to:
  /// **'حد التنبيه'**
  String get lowStockThreshold;

  /// No description provided for @movements.
  ///
  /// In ar, this message translates to:
  /// **'حركة المخزون'**
  String get movements;

  /// No description provided for @noMovements.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حركات بعد.'**
  String get noMovements;

  /// No description provided for @stockReason.
  ///
  /// In ar, this message translates to:
  /// **'{reason, select, initial{رصيد افتتاحي} restock{إضافة} adjustment{تعديل} order_confirmed{تأكيد طلب} order_cancelled{إلغاء طلب} other{{reason}}}'**
  String stockReason(String reason);

  /// No description provided for @newCustomer.
  ///
  /// In ar, this message translates to:
  /// **'عميل جديد'**
  String get newCustomer;

  /// No description provided for @fullName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get fullName;

  /// No description provided for @newCustomerNote.
  ///
  /// In ar, this message translates to:
  /// **'للعميل الذي يزور المركز دون حساب. يمكنك لاحقاً دعوته لربط سجله بحسابه.'**
  String get newCustomerNote;

  /// No description provided for @customerExists.
  ///
  /// In ar, this message translates to:
  /// **'الرقم مسجل مسبقاً'**
  String get customerExists;

  /// No description provided for @accountExistsMessage.
  ///
  /// In ar, this message translates to:
  /// **'يوجد حساب بهذا الرقم في التطبيق. الأرقام غير موثقة، فتأكد من هوية العميل قبل استخدامه.'**
  String get accountExistsMessage;

  /// No description provided for @customerExistsMessage.
  ///
  /// In ar, this message translates to:
  /// **'يوجد سجل لعميل بهذا الرقم.'**
  String get customerExistsMessage;

  /// No description provided for @createAnyway.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء سجل منفصل'**
  String get createAnyway;

  /// No description provided for @searchCustomers.
  ///
  /// In ar, this message translates to:
  /// **'ابحث بالاسم أو رقم الهاتف'**
  String get searchCustomers;

  /// No description provided for @noCustomers.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد عملاء'**
  String get noCustomers;

  /// No description provided for @noCustomersMessage.
  ///
  /// In ar, this message translates to:
  /// **'لا عملاء يطابقون البحث.'**
  String get noCustomersMessage;

  /// No description provided for @noName.
  ///
  /// In ar, this message translates to:
  /// **'بدون اسم'**
  String get noName;

  /// No description provided for @withoutAccount.
  ///
  /// In ar, this message translates to:
  /// **'بدون حساب'**
  String get withoutAccount;

  /// No description provided for @blocked.
  ///
  /// In ar, this message translates to:
  /// **'موقوف'**
  String get blocked;

  /// No description provided for @passwordRequestsNote.
  ///
  /// In ar, this message translates to:
  /// **'تأكد من هوية صاحب الرقم قبل إصدار الرمز، ثم أرسله إلى رقمه نفسه.'**
  String get passwordRequestsNote;

  /// No description provided for @noPasswordRequests.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات'**
  String get noPasswordRequests;

  /// No description provided for @codeAlreadyIssued.
  ///
  /// In ar, this message translates to:
  /// **'صدر رمز لهذا الطلب. إصدار رمز جديد يلغي السابق.'**
  String get codeAlreadyIssued;

  /// No description provided for @issueCode.
  ///
  /// In ar, this message translates to:
  /// **'إصدار رمز'**
  String get issueCode;

  /// No description provided for @passwordCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز كلمة المرور'**
  String get passwordCode;

  /// No description provided for @passwordCodeMessage.
  ///
  /// In ar, this message translates to:
  /// **'رمز تعيين كلمة مرور جديدة في تطبيق مركز الحطاب: {code}. لا تشاركه مع أحد.'**
  String passwordCodeMessage(Object code);

  /// No description provided for @reject.
  ///
  /// In ar, this message translates to:
  /// **'رفض'**
  String get reject;

  /// No description provided for @recordVisit.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل زيارة'**
  String get recordVisit;

  /// No description provided for @service.
  ///
  /// In ar, this message translates to:
  /// **'الخدمة'**
  String get service;

  /// No description provided for @vehicleOptional.
  ///
  /// In ar, this message translates to:
  /// **'السيارة (اختياري)'**
  String get vehicleOptional;

  /// No description provided for @none.
  ///
  /// In ar, this message translates to:
  /// **'بدون'**
  String get none;

  /// No description provided for @amountPaid.
  ///
  /// In ar, this message translates to:
  /// **'المبلغ المستلم (د.ع)'**
  String get amountPaid;

  /// No description provided for @addVehicle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة سيارة'**
  String get addVehicle;

  /// No description provided for @invitation.
  ///
  /// In ar, this message translates to:
  /// **'رمز الدعوة'**
  String get invitation;

  /// No description provided for @invitationMessage.
  ///
  /// In ar, this message translates to:
  /// **'رمز ربط سجلك بحسابك في تطبيق مركز الحطاب: {code}. لا تشاركه مع أحد.'**
  String invitationMessage(Object code);

  /// No description provided for @invite.
  ///
  /// In ar, this message translates to:
  /// **'دعوة لربط الحساب'**
  String get invite;

  /// No description provided for @block.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف الحساب'**
  String get block;

  /// No description provided for @unblock.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الإيقاف'**
  String get unblock;

  /// No description provided for @blockMessage.
  ///
  /// In ar, this message translates to:
  /// **'لن يتمكن العميل من الحجز أو الطلب حتى تلغي الإيقاف.'**
  String get blockMessage;

  /// No description provided for @greeting.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً {name}، معك مركز الحطاب لخدمة السيارات.'**
  String greeting(Object name);

  /// No description provided for @loyalty.
  ///
  /// In ar, this message translates to:
  /// **'برنامج الولاء'**
  String get loyalty;

  /// No description provided for @punches.
  ///
  /// In ar, this message translates to:
  /// **'تبديلات الزيت المحسوبة'**
  String get punches;

  /// No description provided for @rewardsAvailable.
  ///
  /// In ar, this message translates to:
  /// **'تبديلات مجانية متاحة'**
  String get rewardsAvailable;

  /// No description provided for @vehicles.
  ///
  /// In ar, this message translates to:
  /// **'السيارات'**
  String get vehicles;

  /// No description provided for @noVehicles.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد سيارات مسجلة.'**
  String get noVehicles;

  /// No description provided for @serviceHistory.
  ///
  /// In ar, this message translates to:
  /// **'سجل الخدمات'**
  String get serviceHistory;

  /// No description provided for @noRecords.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد خدمات مسجلة.'**
  String get noRecords;

  /// No description provided for @voidRecord.
  ///
  /// In ar, this message translates to:
  /// **'إبطال السجل'**
  String get voidRecord;

  /// No description provided for @voided.
  ///
  /// In ar, this message translates to:
  /// **'مُبطل'**
  String get voided;

  /// No description provided for @deleteCustomer.
  ///
  /// In ar, this message translates to:
  /// **'حذف العميل'**
  String get deleteCustomer;

  /// No description provided for @noOffers.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد عروض'**
  String get noOffers;

  /// No description provided for @noOffersMessage.
  ///
  /// In ar, this message translates to:
  /// **'أضف عرضاً ليظهر في الصفحة الرئيسية للتطبيق.'**
  String get noOffersMessage;

  /// No description provided for @stopped.
  ///
  /// In ar, this message translates to:
  /// **'متوقف'**
  String get stopped;

  /// No description provided for @expired.
  ///
  /// In ar, this message translates to:
  /// **'انتهى'**
  String get expired;

  /// No description provided for @startsOn.
  ///
  /// In ar, this message translates to:
  /// **'يبدأ {date}'**
  String startsOn(Object date);

  /// No description provided for @showingNow.
  ///
  /// In ar, this message translates to:
  /// **'معروض الآن'**
  String get showingNow;

  /// No description provided for @newOffer.
  ///
  /// In ar, this message translates to:
  /// **'عرض جديد'**
  String get newOffer;

  /// No description provided for @editOffer.
  ///
  /// In ar, this message translates to:
  /// **'تعديل العرض'**
  String get editOffer;

  /// No description provided for @pictureRequired.
  ///
  /// In ar, this message translates to:
  /// **'اختر صورة للعرض.'**
  String get pictureRequired;

  /// No description provided for @choosePicture.
  ///
  /// In ar, this message translates to:
  /// **'اختيار صورة'**
  String get choosePicture;

  /// No description provided for @titleAr.
  ///
  /// In ar, this message translates to:
  /// **'العنوان بالعربية'**
  String get titleAr;

  /// No description provided for @titleEn.
  ///
  /// In ar, this message translates to:
  /// **'العنوان بالإنجليزية (اختياري)'**
  String get titleEn;

  /// No description provided for @startsOnLabel.
  ///
  /// In ar, this message translates to:
  /// **'أول يوم'**
  String get startsOnLabel;

  /// No description provided for @endsOnLabel.
  ///
  /// In ar, this message translates to:
  /// **'آخر يوم (اختياري)'**
  String get endsOnLabel;

  /// No description provided for @opens.
  ///
  /// In ar, this message translates to:
  /// **'عند الضغط يفتح'**
  String get opens;

  /// No description provided for @product.
  ///
  /// In ar, this message translates to:
  /// **'المنتج'**
  String get product;

  /// No description provided for @activeOffer.
  ///
  /// In ar, this message translates to:
  /// **'العرض مفعّل'**
  String get activeOffer;

  /// No description provided for @date.
  ///
  /// In ar, this message translates to:
  /// **'التاريخ'**
  String get date;

  /// No description provided for @ordersCompleted.
  ///
  /// In ar, this message translates to:
  /// **'طلبات مكتملة'**
  String get ordersCompleted;

  /// No description provided for @servicesDone.
  ///
  /// In ar, this message translates to:
  /// **'خدمات منجزة'**
  String get servicesDone;

  /// No description provided for @times.
  ///
  /// In ar, this message translates to:
  /// **'المرات'**
  String get times;

  /// No description provided for @count.
  ///
  /// In ar, this message translates to:
  /// **'العدد'**
  String get count;

  /// No description provided for @exportCsv.
  ///
  /// In ar, this message translates to:
  /// **'تصدير CSV'**
  String get exportCsv;

  /// No description provided for @centre.
  ///
  /// In ar, this message translates to:
  /// **'معلومات المركز'**
  String get centre;

  /// No description provided for @bookingSettings.
  ///
  /// In ar, this message translates to:
  /// **'الحجوزات وأوقات العمل'**
  String get bookingSettings;

  /// No description provided for @delivery.
  ///
  /// In ar, this message translates to:
  /// **'التوصيل'**
  String get delivery;

  /// No description provided for @vehicleNames.
  ///
  /// In ar, this message translates to:
  /// **'أنواع السيارات'**
  String get vehicleNames;

  /// No description provided for @auditLog.
  ///
  /// In ar, this message translates to:
  /// **'سجل التغييرات'**
  String get auditLog;

  /// No description provided for @whatsappNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم واتساب المركز'**
  String get whatsappNumber;

  /// No description provided for @addressAr.
  ///
  /// In ar, this message translates to:
  /// **'العنوان بالعربية'**
  String get addressAr;

  /// No description provided for @addressEn.
  ///
  /// In ar, this message translates to:
  /// **'العنوان بالإنجليزية'**
  String get addressEn;

  /// No description provided for @mapLocation.
  ///
  /// In ar, this message translates to:
  /// **'موقع المركز'**
  String get mapLocation;

  /// No description provided for @mapLocationHelp.
  ///
  /// In ar, this message translates to:
  /// **'انسخ الإحداثيات من خرائط Google، مثل 33.3152, 44.3661'**
  String get mapLocationHelp;

  /// No description provided for @loyaltyCount.
  ///
  /// In ar, this message translates to:
  /// **'عدد التبديلات للحصول على تبديل مجاني'**
  String get loyaltyCount;

  /// No description provided for @retentionDays.
  ///
  /// In ar, this message translates to:
  /// **'أيام الاحتفاظ بموقع التوصيل'**
  String get retentionDays;

  /// No description provided for @retentionHelp.
  ///
  /// In ar, this message translates to:
  /// **'تُحسب بعد انتهاء الطلب، ثم يُحذف الموقع'**
  String get retentionHelp;

  /// No description provided for @workingHours.
  ///
  /// In ar, this message translates to:
  /// **'أوقات العمل'**
  String get workingHours;

  /// No description provided for @opensAt.
  ///
  /// In ar, this message translates to:
  /// **'وقت الفتح'**
  String get opensAt;

  /// No description provided for @closesAt.
  ///
  /// In ar, this message translates to:
  /// **'وقت الإغلاق'**
  String get closesAt;

  /// No description provided for @closed.
  ///
  /// In ar, this message translates to:
  /// **'مغلق'**
  String get closed;

  /// No description provided for @holidays.
  ///
  /// In ar, this message translates to:
  /// **'العطل'**
  String get holidays;

  /// No description provided for @addHoliday.
  ///
  /// In ar, this message translates to:
  /// **'إضافة عطلة'**
  String get addHoliday;

  /// No description provided for @noHolidays.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد عطل قادمة.'**
  String get noHolidays;

  /// No description provided for @holidayNote.
  ///
  /// In ar, this message translates to:
  /// **'العطل وتغيير الأوقات لا تلغي الحجوزات الموجودة.'**
  String get holidayNote;

  /// No description provided for @from.
  ///
  /// In ar, this message translates to:
  /// **'من'**
  String get from;

  /// No description provided for @to.
  ///
  /// In ar, this message translates to:
  /// **'إلى'**
  String get to;

  /// No description provided for @capacity.
  ///
  /// In ar, this message translates to:
  /// **'عدد السيارات في الوقت نفسه'**
  String get capacity;

  /// No description provided for @maxPerDay.
  ///
  /// In ar, this message translates to:
  /// **'أقصى عدد حجوزات في اليوم (اختياري)'**
  String get maxPerDay;

  /// No description provided for @emptyMeansNoLimit.
  ///
  /// In ar, this message translates to:
  /// **'اتركه فارغاً لعدم وضع حد'**
  String get emptyMeansNoLimit;

  /// No description provided for @maxPerCustomer.
  ///
  /// In ar, this message translates to:
  /// **'أقصى عدد حجوزات مفتوحة للعميل'**
  String get maxPerCustomer;

  /// No description provided for @slotInterval.
  ///
  /// In ar, this message translates to:
  /// **'الفاصل بين المواعيد'**
  String get slotInterval;

  /// No description provided for @minNotice.
  ///
  /// In ar, this message translates to:
  /// **'أقل مدة قبل الموعد (بالدقائق)'**
  String get minNotice;

  /// No description provided for @maxDaysAhead.
  ///
  /// In ar, this message translates to:
  /// **'أقصى عدد أيام للحجز المسبق'**
  String get maxDaysAhead;

  /// No description provided for @cancelCutoff.
  ///
  /// In ar, this message translates to:
  /// **'آخر وقت للإلغاء قبل الموعد (بالدقائق)'**
  String get cancelCutoff;

  /// No description provided for @defaultFee.
  ///
  /// In ar, this message translates to:
  /// **'أجرة التوصيل العامة'**
  String get defaultFee;

  /// No description provided for @deliverHere.
  ///
  /// In ar, this message translates to:
  /// **'التوصيل متاح لهذه المحافظة'**
  String get deliverHere;

  /// No description provided for @specialFee.
  ///
  /// In ar, this message translates to:
  /// **'أجرة خاصة (اختياري)'**
  String get specialFee;

  /// No description provided for @emptyMeansDefault.
  ///
  /// In ar, this message translates to:
  /// **'اتركه فارغاً لاستخدام الأجرة العامة'**
  String get emptyMeansDefault;

  /// No description provided for @deliveryAvailable.
  ///
  /// In ar, this message translates to:
  /// **'خدمة التوصيل متاحة'**
  String get deliveryAvailable;

  /// No description provided for @governorates.
  ///
  /// In ar, this message translates to:
  /// **'المحافظات'**
  String get governorates;

  /// No description provided for @noDeliveryHere.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد توصيل'**
  String get noDeliveryHere;

  /// No description provided for @addMake.
  ///
  /// In ar, this message translates to:
  /// **'إضافة شركة'**
  String get addMake;

  /// No description provided for @addModel.
  ///
  /// In ar, this message translates to:
  /// **'إضافة موديل'**
  String get addModel;

  /// No description provided for @deleteMake.
  ///
  /// In ar, this message translates to:
  /// **'حذف الشركة'**
  String get deleteMake;

  /// No description provided for @deleteMakeMessage.
  ///
  /// In ar, this message translates to:
  /// **'ستُحذف الشركة وكل موديلاتها نهائياً.'**
  String get deleteMakeMessage;

  /// No description provided for @auditAction.
  ///
  /// In ar, this message translates to:
  /// **'{action, select, insert{إضافة} update{تعديل} delete{حذف} set_booking_status{تغيير حالة} complete_booking{إنهاء} record_visit{تسجيل زيارة} void_service_record{إبطال} set_order_status{تغيير حالة} set_order_delivery_fee{تعديل أجرة التوصيل} create_walk_in_customer{إنشاء} set_customer_blocked{إيقاف أو تفعيل} create_invitation{إنشاء دعوة} redeem_invitation{ربط السجل} issue_password_reset{إصدار رمز} reject_password_reset{رفض} delete_customer{حذف} resend_notification{إعادة إرسال} announce_offer{إشعار بعرض} other{{action}}}'**
  String auditAction(String action);

  /// No description provided for @auditEntity.
  ///
  /// In ar, this message translates to:
  /// **'{entity, select, app_settings{معلومات المركز} admin_users{المديرون} vehicle_makes{شركات السيارات} vehicle_models{موديلات السيارات} service_categories{تصنيفات الخدمات} services{الخدمات} service_images{صور الخدمات} product_categories{تصنيفات المنتجات} products{المنتجات} product_images{صور المنتجات} product_vehicle_compatibility{توافق المنتجات} banners{العروض} inventory{المخزون} booking_settings{إعدادات الحجز} business_hours{أوقات العمل} holidays{العطل} delivery_settings{إعدادات التوصيل} governorates{المحافظات} bookings{الحجوزات} orders{الطلبات} service_records{سجل الخدمات} profiles{العملاء} password_reset_requests{طلبات كلمة المرور} notifications{الإشعارات} other{{entity}}}'**
  String auditEntity(String entity);

  /// No description provided for @sentNotifications.
  ///
  /// In ar, this message translates to:
  /// **'سجل الإشعارات'**
  String get sentNotifications;

  /// No description provided for @noNotifications.
  ///
  /// In ar, this message translates to:
  /// **'لم تُرسل إشعارات بعد.'**
  String get noNotifications;

  /// No description provided for @resend.
  ///
  /// In ar, this message translates to:
  /// **'إعادة الإرسال'**
  String get resend;

  /// No description provided for @pushState.
  ///
  /// In ar, this message translates to:
  /// **'{state, select, queued{بانتظار الإرسال} accepted{سُلّم لخدمة الإشعارات} delivered{وصل إلى الجهاز} failed{لم يصل} other{{state}}}'**
  String pushState(String state);

  /// No description provided for @pushError.
  ///
  /// In ar, this message translates to:
  /// **'{code, select, not_subscribed{العميل لم يفعّل الإشعارات. يراها داخل التطبيق فقط.} expired{انتهى وقت الإشعار قبل إرساله.} no_account{لم يعد للعميل حساب.} unreachable{تعذر الوصول إلى خدمة الإشعارات.} other{رفضته خدمة الإشعارات. ({code})}}'**
  String pushError(String code);

  /// No description provided for @announce.
  ///
  /// In ar, this message translates to:
  /// **'إرسال إشعار بالعرض'**
  String get announce;

  /// No description provided for @announceMessage.
  ///
  /// In ar, this message translates to:
  /// **'يصل الإشعار مرة واحدة إلى العملاء الذين وافقوا على استلام العروض.'**
  String get announceMessage;

  /// No description provided for @announced.
  ///
  /// In ar, this message translates to:
  /// **'أُرسل العرض إلى {count} من العملاء.'**
  String announced(Object count);

  /// No description provided for @oldPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر قبل التخفيض (د.ع)'**
  String get oldPrice;

  /// No description provided for @oldPriceHelp.
  ///
  /// In ar, this message translates to:
  /// **'اختياري. يظهر مشطوباً مع نسبة التخفيض. السعر الحالي هو ما يدفعه الزبون.'**
  String get oldPriceHelp;

  /// No description provided for @coupons.
  ///
  /// In ar, this message translates to:
  /// **'الكوبونات'**
  String get coupons;

  /// No description provided for @newCoupon.
  ///
  /// In ar, this message translates to:
  /// **'كوبون جديد'**
  String get newCoupon;

  /// No description provided for @editCoupon.
  ///
  /// In ar, this message translates to:
  /// **'تعديل الكوبون'**
  String get editCoupon;

  /// No description provided for @noCoupons.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد كوبونات'**
  String get noCoupons;

  /// No description provided for @noCouponsMessage.
  ///
  /// In ar, this message translates to:
  /// **'أنشئ رمز خصم يكتبه الزبون عند إتمام طلبه من المتجر.'**
  String get noCouponsMessage;

  /// No description provided for @couponCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز الكوبون'**
  String get couponCode;

  /// No description provided for @couponCodeHelp.
  ///
  /// In ar, this message translates to:
  /// **'من 3 إلى 20 حرفاً إنجليزياً أو رقماً، دون مسافات.'**
  String get couponCodeHelp;

  /// No description provided for @couponStoreOnly.
  ///
  /// In ar, this message translates to:
  /// **'يخصم الكوبون من ثمن المنتجات في طلبات المتجر، ولا يشمل رسوم التوصيل ولا حجوزات الخدمات.'**
  String get couponStoreOnly;

  /// No description provided for @couponKind.
  ///
  /// In ar, this message translates to:
  /// **'نوع الخصم'**
  String get couponKind;

  /// No description provided for @couponPercent.
  ///
  /// In ar, this message translates to:
  /// **'نسبة مئوية'**
  String get couponPercent;

  /// No description provided for @couponAmount.
  ///
  /// In ar, this message translates to:
  /// **'مبلغ ثابت'**
  String get couponAmount;

  /// No description provided for @percentOff.
  ///
  /// In ar, this message translates to:
  /// **'نسبة الخصم (%)'**
  String get percentOff;

  /// No description provided for @amountOff.
  ///
  /// In ar, this message translates to:
  /// **'مبلغ الخصم (د.ع)'**
  String get amountOff;

  /// No description provided for @maxDiscount.
  ///
  /// In ar, this message translates to:
  /// **'أعلى خصم (د.ع، اختياري)'**
  String get maxDiscount;

  /// No description provided for @minSubtotal.
  ///
  /// In ar, this message translates to:
  /// **'أقل مبلغ للطلب (د.ع)'**
  String get minSubtotal;

  /// No description provided for @maxUses.
  ///
  /// In ar, this message translates to:
  /// **'عدد الاستخدامات الكلي (اختياري)'**
  String get maxUses;

  /// No description provided for @maxUsesPerCustomer.
  ///
  /// In ar, this message translates to:
  /// **'عدد الاستخدامات لكل زبون'**
  String get maxUsesPerCustomer;

  /// No description provided for @activeCoupon.
  ///
  /// In ar, this message translates to:
  /// **'الكوبون مفعّل'**
  String get activeCoupon;

  /// No description provided for @usedUp.
  ///
  /// In ar, this message translates to:
  /// **'نفد'**
  String get usedUp;

  /// No description provided for @oilDays.
  ///
  /// In ar, this message translates to:
  /// **'مدة تذكير تبديل الزيت (أيام)'**
  String get oilDays;

  /// No description provided for @oilDaysHelp.
  ///
  /// In ar, this message translates to:
  /// **'يُنشأ التذكير تلقائياً بعد كل تبديل زيت، ويستطيع الزبون تغيير تاريخه.'**
  String get oilDaysHelp;

  /// No description provided for @discountEnds.
  ///
  /// In ar, this message translates to:
  /// **'آخر يوم للتخفيض (اختياري)'**
  String get discountEnds;

  /// No description provided for @discountEndsHelp.
  ///
  /// In ar, this message translates to:
  /// **'يرى الزبون عدّاً تنازلياً، ويعود السعر القديم وحده بعد نهاية هذا اليوم.'**
  String get discountEndsHelp;

  /// No description provided for @reviews.
  ///
  /// In ar, this message translates to:
  /// **'التقييمات'**
  String get reviews;

  /// No description provided for @noReviews.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد تقييمات بعد'**
  String get noReviews;

  /// No description provided for @noReviewsMessage.
  ///
  /// In ar, this message translates to:
  /// **'يقيّم الزبون بعد اكتمال الحجز أو الطلب، ويظهر رأيه هنا.'**
  String get noReviewsMessage;

  /// No description provided for @openBooking.
  ///
  /// In ar, this message translates to:
  /// **'فتح الحجز'**
  String get openBooking;

  /// No description provided for @openOrder.
  ///
  /// In ar, this message translates to:
  /// **'فتح الطلب'**
  String get openOrder;

  /// No description provided for @customerReview.
  ///
  /// In ar, this message translates to:
  /// **'تقييم الزبون'**
  String get customerReview;

  /// No description provided for @couponUses.
  ///
  /// In ar, this message translates to:
  /// **'استُخدم {count} من {max}'**
  String couponUses(Object count, Object max);

  /// No description provided for @couponUsesOpen.
  ///
  /// In ar, this message translates to:
  /// **'استُخدم {count}'**
  String couponUsesOpen(Object count);

  /// No description provided for @ratingOf.
  ///
  /// In ar, this message translates to:
  /// **'{count} من 5'**
  String ratingOf(Object count);

  /// No description provided for @descriptionHelp.
  ///
  /// In ar, this message translates to:
  /// **'ابدأ السطر بشرطة - ليظهر ضمن قائمة «تشمل الخدمة».'**
  String get descriptionHelp;
}

class _AdminL10nDelegate extends LocalizationsDelegate<AdminL10n> {
  const _AdminL10nDelegate();

  @override
  Future<AdminL10n> load(Locale locale) {
    return SynchronousFuture<AdminL10n>(lookupAdminL10n(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AdminL10nDelegate old) => false;
}

AdminL10n lookupAdminL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AdminL10nAr();
    case 'en':
      return AdminL10nEn();
  }

  throw FlutterError(
    'AdminL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
