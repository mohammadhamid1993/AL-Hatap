import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'customer_l10n_ar.dart';
import 'customer_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CustomerL10n
/// returned by `CustomerL10n.of(context)`.
///
/// Applications need to include `CustomerL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/customer_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CustomerL10n.localizationsDelegates,
///   supportedLocales: CustomerL10n.supportedLocales,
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
/// be consistent with the languages listed in the CustomerL10n.supportedLocales
/// property.
abstract class CustomerL10n {
  CustomerL10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CustomerL10n of(BuildContext context) {
    return Localizations.of<CustomerL10n>(context, CustomerL10n)!;
  }

  static const LocalizationsDelegate<CustomerL10n> delegate =
      _CustomerL10nDelegate();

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
  /// **'مركز الحطاب'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get home;

  /// No description provided for @services.
  ///
  /// In ar, this message translates to:
  /// **'الخدمات'**
  String get services;

  /// No description provided for @store.
  ///
  /// In ar, this message translates to:
  /// **'المتجر'**
  String get store;

  /// No description provided for @bookings.
  ///
  /// In ar, this message translates to:
  /// **'حجوزاتي'**
  String get bookings;

  /// No description provided for @account.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get account;

  /// No description provided for @openStore.
  ///
  /// In ar, this message translates to:
  /// **'افتح المتجر'**
  String get openStore;

  /// No description provided for @servicesEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد خدمات لعرضها'**
  String get servicesEmptyTitle;

  /// No description provided for @servicesEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'لم يضف المركز خدمات بعد.'**
  String get servicesEmptyMessage;

  /// No description provided for @storeEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد منتجات لعرضها'**
  String get storeEmptyTitle;

  /// No description provided for @storeEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد منتجات تطابق اختيارك.'**
  String get storeEmptyMessage;

  /// No description provided for @bookingsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حجوزات'**
  String get bookingsEmptyTitle;

  /// No description provided for @bookingsEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'احجز موعدك الأول واختر الوقت الذي يناسبك.'**
  String get bookingsEmptyMessage;

  /// No description provided for @accountEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم تسجّل الدخول'**
  String get accountEmptyTitle;

  /// No description provided for @accountEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لحجز المواعيد ومتابعة طلباتك وجمع عمليات الولاء.'**
  String get accountEmptyMessage;

  /// No description provided for @signUp.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get signUp;

  /// No description provided for @fullName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get fullName;

  /// No description provided for @haveAccount.
  ///
  /// In ar, this message translates to:
  /// **'لدي حساب'**
  String get haveAccount;

  /// No description provided for @noAccount.
  ///
  /// In ar, this message translates to:
  /// **'ليس لدي حساب'**
  String get noAccount;

  /// No description provided for @forgotPassword.
  ///
  /// In ar, this message translates to:
  /// **'نسيت كلمة المرور'**
  String get forgotPassword;

  /// No description provided for @resetIntro.
  ///
  /// In ar, this message translates to:
  /// **'اطلب رمزًا، وسيرسله المركز إلى رقمك المسجّل عبر واتساب. الرمز صالح 30 دقيقة.'**
  String get resetIntro;

  /// No description provided for @requestCode.
  ///
  /// In ar, this message translates to:
  /// **'طلب الرمز'**
  String get requestCode;

  /// No description provided for @codeRequested.
  ///
  /// In ar, this message translates to:
  /// **'إذا كان الرقم مسجّلًا فسيصلك الرمز من المركز عبر واتساب.'**
  String get codeRequested;

  /// No description provided for @haveCode.
  ///
  /// In ar, this message translates to:
  /// **'وصلني الرمز'**
  String get haveCode;

  /// No description provided for @resetCode.
  ///
  /// In ar, this message translates to:
  /// **'الرمز'**
  String get resetCode;

  /// No description provided for @newPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة'**
  String get newPassword;

  /// No description provided for @setPassword.
  ///
  /// In ar, this message translates to:
  /// **'تعيين كلمة المرور'**
  String get setPassword;

  /// No description provided for @passwordChanged.
  ///
  /// In ar, this message translates to:
  /// **'تغيّرت كلمة المرور.'**
  String get passwordChanged;

  /// No description provided for @currentPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الحالية'**
  String get currentPassword;

  /// No description provided for @changePassword.
  ///
  /// In ar, this message translates to:
  /// **'تغيير كلمة المرور'**
  String get changePassword;

  /// No description provided for @profile.
  ///
  /// In ar, this message translates to:
  /// **'الملف الشخصي'**
  String get profile;

  /// No description provided for @marketing.
  ///
  /// In ar, this message translates to:
  /// **'استلام إشعارات العروض'**
  String get marketing;

  /// No description provided for @marketingOffer.
  ///
  /// In ar, this message translates to:
  /// **'هل تريد أن نخبرك بالعروض والمنتجات والخدمات الجديدة؟ توقفها متى شئت من ملفك الشخصي.'**
  String get marketingOffer;

  /// No description provided for @marketingAgree.
  ///
  /// In ar, this message translates to:
  /// **'نعم، أخبروني'**
  String get marketingAgree;

  /// No description provided for @deleteAccount.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get deleteAccount;

  /// No description provided for @deleteAccountMessage.
  ///
  /// In ar, this message translates to:
  /// **'يُحذف حسابك وسياراتك وعمليات الولاء والمكافآت نهائيًا، وتُلغى الحجوزات والطلبات غير المؤكدة. لا يمكن التراجع.'**
  String get deleteAccountMessage;

  /// No description provided for @vehicles.
  ///
  /// In ar, this message translates to:
  /// **'سياراتي'**
  String get vehicles;

  /// No description provided for @addVehicle.
  ///
  /// In ar, this message translates to:
  /// **'إضافة سيارة'**
  String get addVehicle;

  /// No description provided for @editVehicle.
  ///
  /// In ar, this message translates to:
  /// **'تعديل السيارة'**
  String get editVehicle;

  /// No description provided for @vehiclesEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد سيارات'**
  String get vehiclesEmptyTitle;

  /// No description provided for @vehiclesEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'أضف سيارتك لتحجز لها وتعرف القطع المناسبة.'**
  String get vehiclesEmptyMessage;

  /// No description provided for @photo.
  ///
  /// In ar, this message translates to:
  /// **'صورة السيارة'**
  String get photo;

  /// No description provided for @choosePhoto.
  ///
  /// In ar, this message translates to:
  /// **'اختيار صورة'**
  String get choosePhoto;

  /// No description provided for @removePhoto.
  ///
  /// In ar, this message translates to:
  /// **'إزالة الصورة'**
  String get removePhoto;

  /// No description provided for @deleteVehicleMessage.
  ///
  /// In ar, this message translates to:
  /// **'تختفي السيارة من حسابك. يبقى سجل خدماتها محفوظًا لدى المركز.'**
  String get deleteVehicleMessage;

  /// No description provided for @serviceHistory.
  ///
  /// In ar, this message translates to:
  /// **'سجل الخدمات'**
  String get serviceHistory;

  /// No description provided for @serviceHistoryEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد خدمات مسجّلة لهذه السيارة.'**
  String get serviceHistoryEmpty;

  /// No description provided for @bookNow.
  ///
  /// In ar, this message translates to:
  /// **'احجز موعدًا'**
  String get bookNow;

  /// No description provided for @newBooking.
  ///
  /// In ar, this message translates to:
  /// **'حجز جديد'**
  String get newBooking;

  /// No description provided for @priceFrom.
  ///
  /// In ar, this message translates to:
  /// **'يبدأ من {price}'**
  String priceFrom(String price);

  /// No description provided for @notBookable.
  ///
  /// In ar, this message translates to:
  /// **'هذه الخدمة لا تُحجز من التطبيق. تواصل مع المركز.'**
  String get notBookable;

  /// No description provided for @chooseServices.
  ///
  /// In ar, this message translates to:
  /// **'الخدمات'**
  String get chooseServices;

  /// No description provided for @chooseVehicle.
  ///
  /// In ar, this message translates to:
  /// **'السيارة'**
  String get chooseVehicle;

  /// No description provided for @chooseDay.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get chooseDay;

  /// No description provided for @chooseTime.
  ///
  /// In ar, this message translates to:
  /// **'الوقت'**
  String get chooseTime;

  /// No description provided for @noSlots.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد أوقات متاحة في هذا اليوم.'**
  String get noSlots;

  /// No description provided for @noOpenDays.
  ///
  /// In ar, this message translates to:
  /// **'لم يحدد المركز أوقات العمل بعد.'**
  String get noOpenDays;

  /// No description provided for @useReward.
  ///
  /// In ar, this message translates to:
  /// **'استخدام تبديل الزيت المجاني'**
  String get useReward;

  /// No description provided for @noteOptional.
  ///
  /// In ar, this message translates to:
  /// **'ملاحظات (اختياري)'**
  String get noteOptional;

  /// No description provided for @estimatedTotal.
  ///
  /// In ar, this message translates to:
  /// **'السعر التقديري'**
  String get estimatedTotal;

  /// No description provided for @duration.
  ///
  /// In ar, this message translates to:
  /// **'المدة التقريبية'**
  String get duration;

  /// No description provided for @sendBooking.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الحجز'**
  String get sendBooking;

  /// No description provided for @bookingSent.
  ///
  /// In ar, this message translates to:
  /// **'وصل حجزك إلى المركز. سنخبرك عند تأكيده.'**
  String get bookingSent;

  /// No description provided for @bookingNumber.
  ///
  /// In ar, this message translates to:
  /// **'حجز رقم {number}'**
  String bookingNumber(int number);

  /// No description provided for @cancelBooking.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الحجز'**
  String get cancelBooking;

  /// No description provided for @cancelBookingMessage.
  ///
  /// In ar, this message translates to:
  /// **'سيُتاح الموعد لزبون آخر.'**
  String get cancelBookingMessage;

  /// No description provided for @cancelUntil.
  ///
  /// In ar, this message translates to:
  /// **'يمكنك الإلغاء من التطبيق قبل الموعد بـ {duration}.'**
  String cancelUntil(String duration);

  /// No description provided for @freeOilChange.
  ///
  /// In ar, this message translates to:
  /// **'تبديل زيت مجاني'**
  String get freeOilChange;

  /// No description provided for @reason.
  ///
  /// In ar, this message translates to:
  /// **'السبب'**
  String get reason;

  /// No description provided for @search.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن منتج'**
  String get search;

  /// No description provided for @allCategories.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get allCategories;

  /// No description provided for @forMyCar.
  ///
  /// In ar, this message translates to:
  /// **'يناسب سيارتي'**
  String get forMyCar;

  /// No description provided for @anyCar.
  ///
  /// In ar, this message translates to:
  /// **'كل السيارات'**
  String get anyCar;

  /// No description provided for @availabilityOnOrder.
  ///
  /// In ar, this message translates to:
  /// **'غير متوفر حاليًا. يمكنك طلبه ويؤكده المركز.'**
  String get availabilityOnOrder;

  /// No description provided for @available.
  ///
  /// In ar, this message translates to:
  /// **'متوفر'**
  String get available;

  /// No description provided for @fitsAll.
  ///
  /// In ar, this message translates to:
  /// **'يناسب جميع السيارات'**
  String get fitsAll;

  /// No description provided for @fits.
  ///
  /// In ar, this message translates to:
  /// **'يناسب'**
  String get fits;

  /// No description provided for @specs.
  ///
  /// In ar, this message translates to:
  /// **'المواصفات'**
  String get specs;

  /// No description provided for @allModels.
  ///
  /// In ar, this message translates to:
  /// **'كل الموديلات'**
  String get allModels;

  /// No description provided for @yearsRange.
  ///
  /// In ar, this message translates to:
  /// **'{from} – {to}'**
  String yearsRange(String from, String to);

  /// No description provided for @addToCart.
  ///
  /// In ar, this message translates to:
  /// **'أضف إلى السلة'**
  String get addToCart;

  /// No description provided for @addedToCart.
  ///
  /// In ar, this message translates to:
  /// **'أُضيف إلى السلة'**
  String get addedToCart;

  /// No description provided for @cart.
  ///
  /// In ar, this message translates to:
  /// **'السلة'**
  String get cart;

  /// No description provided for @cartEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'السلة فارغة'**
  String get cartEmptyTitle;

  /// No description provided for @cartEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'أضف منتجات من المتجر لتطلبها.'**
  String get cartEmptyMessage;

  /// No description provided for @quantity.
  ///
  /// In ar, this message translates to:
  /// **'الكمية'**
  String get quantity;

  /// No description provided for @increase.
  ///
  /// In ar, this message translates to:
  /// **'زيادة'**
  String get increase;

  /// No description provided for @decrease.
  ///
  /// In ar, this message translates to:
  /// **'تقليل'**
  String get decrease;

  /// No description provided for @remove.
  ///
  /// In ar, this message translates to:
  /// **'إزالة'**
  String get remove;

  /// No description provided for @noLongerSold.
  ///
  /// In ar, this message translates to:
  /// **'لم يعد هذا المنتج معروضًا. أزله للمتابعة.'**
  String get noLongerSold;

  /// No description provided for @checkout.
  ///
  /// In ar, this message translates to:
  /// **'إتمام الطلب'**
  String get checkout;

  /// No description provided for @receiveMethod.
  ///
  /// In ar, this message translates to:
  /// **'طريقة الاستلام'**
  String get receiveMethod;

  /// No description provided for @governorate.
  ///
  /// In ar, this message translates to:
  /// **'المحافظة'**
  String get governorate;

  /// No description provided for @location.
  ///
  /// In ar, this message translates to:
  /// **'موقع التوصيل'**
  String get location;

  /// No description provided for @chooseOnMap.
  ///
  /// In ar, this message translates to:
  /// **'تحديد الموقع على الخريطة'**
  String get chooseOnMap;

  /// No description provided for @changeLocation.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الموقع'**
  String get changeLocation;

  /// No description provided for @locationChosen.
  ///
  /// In ar, this message translates to:
  /// **'تم تحديد الموقع'**
  String get locationChosen;

  /// No description provided for @locationRequired.
  ///
  /// In ar, this message translates to:
  /// **'حدّد موقع التوصيل على الخريطة.'**
  String get locationRequired;

  /// No description provided for @locationPrivacy.
  ///
  /// In ar, this message translates to:
  /// **'يُستخدم الموقع لتوصيل هذا الطلب فقط، ثم يُحذف بعد انتهائه.'**
  String get locationPrivacy;

  /// No description provided for @useThisLocation.
  ///
  /// In ar, this message translates to:
  /// **'اعتماد هذا الموقع'**
  String get useThisLocation;

  /// No description provided for @myLocation.
  ///
  /// In ar, this message translates to:
  /// **'موقعي الحالي'**
  String get myLocation;

  /// No description provided for @locationUnavailable.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر معرفة موقعك. حرّك الخريطة إليه.'**
  String get locationUnavailable;

  /// No description provided for @mapHint.
  ///
  /// In ar, this message translates to:
  /// **'حرّك الخريطة حتى يصبح المؤشر فوق المكان.'**
  String get mapHint;

  /// No description provided for @sendOrder.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الطلب'**
  String get sendOrder;

  /// No description provided for @orderSent.
  ///
  /// In ar, this message translates to:
  /// **'وصل طلبك إلى المركز. سنخبرك عند تأكيده.'**
  String get orderSent;

  /// No description provided for @openMap.
  ///
  /// In ar, this message translates to:
  /// **'فتح الموقع في الخريطة'**
  String get openMap;

  /// No description provided for @orders.
  ///
  /// In ar, this message translates to:
  /// **'طلباتي'**
  String get orders;

  /// No description provided for @orderNumber.
  ///
  /// In ar, this message translates to:
  /// **'طلب رقم {number}'**
  String orderNumber(int number);

  /// No description provided for @ordersEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد طلبات'**
  String get ordersEmptyTitle;

  /// No description provided for @ordersEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'ستظهر طلباتك من المتجر هنا.'**
  String get ordersEmptyMessage;

  /// No description provided for @cancelOrder.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الطلب'**
  String get cancelOrder;

  /// No description provided for @cancelOrderMessage.
  ///
  /// In ar, this message translates to:
  /// **'لن يصل الطلب إلى المركز بعد الإلغاء.'**
  String get cancelOrderMessage;

  /// No description provided for @reorder.
  ///
  /// In ar, this message translates to:
  /// **'إعادة الطلب'**
  String get reorder;

  /// No description provided for @share.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة'**
  String get share;

  /// No description provided for @contactWhatsApp.
  ///
  /// In ar, this message translates to:
  /// **'تواصل عبر واتساب'**
  String get contactWhatsApp;

  /// No description provided for @orderQuestion.
  ///
  /// In ar, this message translates to:
  /// **'مرحبًا، أستفسر عن الطلب رقم {number}.'**
  String orderQuestion(int number);

  /// No description provided for @track.
  ///
  /// In ar, this message translates to:
  /// **'متابعة الحالة'**
  String get track;

  /// No description provided for @notFound.
  ///
  /// In ar, this message translates to:
  /// **'لم نجد هذه الصفحة في حسابك.'**
  String get notFound;

  /// No description provided for @loyalty.
  ///
  /// In ar, this message translates to:
  /// **'بطاقة الولاء'**
  String get loyalty;

  /// No description provided for @loyaltyRemaining.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{اكتملت البطاقة} =1{بقيت عملية واحدة لتبديل زيت مجاني} =2{بقيت عمليتان لتبديل زيت مجاني} few{بقيت {count} عمليات لتبديل زيت مجاني} other{بقيت {count} عملية لتبديل زيت مجاني}}'**
  String loyaltyRemaining(int count);

  /// No description provided for @loyaltyProgress.
  ///
  /// In ar, this message translates to:
  /// **'{done} من {target}'**
  String loyaltyProgress(int done, int target);

  /// No description provided for @loyaltyRule.
  ///
  /// In ar, this message translates to:
  /// **'كل {target} عمليات تبديل زيت مدفوعة تمنحك عملية مجانية تشمل الزيت والفلتر وأجور العمل.'**
  String loyaltyRule(int target);

  /// No description provided for @rewardsReady.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{لديك تبديل زيت مجاني} =2{لديك تبديلا زيت مجانيان} other{لديك {count} تبديلات زيت مجانية}}'**
  String rewardsReady(int count);

  /// No description provided for @rewards.
  ///
  /// In ar, this message translates to:
  /// **'المكافآت'**
  String get rewards;

  /// No description provided for @rewardEarned.
  ///
  /// In ar, this message translates to:
  /// **'استُحقت في {date}'**
  String rewardEarned(String date);

  /// No description provided for @rewardUsed.
  ///
  /// In ar, this message translates to:
  /// **'استُخدمت في {date}'**
  String rewardUsed(String date);

  /// No description provided for @history.
  ///
  /// In ar, this message translates to:
  /// **'سجل العمليات'**
  String get history;

  /// No description provided for @historyEmpty.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد عمليات مسجّلة بعد.'**
  String get historyEmpty;

  /// No description provided for @inviteTitle.
  ///
  /// In ar, this message translates to:
  /// **'هل زرت المركز من قبل؟'**
  String get inviteTitle;

  /// No description provided for @inviteMessage.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رمز الدعوة الذي أرسله المركز لنقل عملياتك السابقة إلى حسابك.'**
  String get inviteMessage;

  /// No description provided for @inviteCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز الدعوة'**
  String get inviteCode;

  /// No description provided for @link.
  ///
  /// In ar, this message translates to:
  /// **'ربط'**
  String get link;

  /// No description provided for @linked.
  ///
  /// In ar, this message translates to:
  /// **'انتقلت عملياتك السابقة إلى حسابك.'**
  String get linked;

  /// No description provided for @notifications.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات'**
  String get notifications;

  /// No description provided for @notificationsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد إشعارات'**
  String get notificationsEmptyTitle;

  /// No description provided for @notificationsEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'ستصلك هنا تحديثات الحجوزات والطلبات والولاء.'**
  String get notificationsEmptyMessage;

  /// No description provided for @offers.
  ///
  /// In ar, this message translates to:
  /// **'العروض'**
  String get offers;

  /// No description provided for @featured.
  ///
  /// In ar, this message translates to:
  /// **'منتجات مميزة'**
  String get featured;

  /// No description provided for @seeAll.
  ///
  /// In ar, this message translates to:
  /// **'عرض الكل'**
  String get seeAll;

  /// No description provided for @visitUs.
  ///
  /// In ar, this message translates to:
  /// **'زيارة المركز'**
  String get visitUs;

  /// No description provided for @unread.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, other{{count} غير مقروء}}'**
  String unread(int count);

  /// No description provided for @pushOffer.
  ///
  /// In ar, this message translates to:
  /// **'ليصلك تأكيد حجوزاتك وطلباتك فورًا.'**
  String get pushOffer;

  /// No description provided for @pushEnable.
  ///
  /// In ar, this message translates to:
  /// **'تفعيل الإشعارات'**
  String get pushEnable;

  /// No description provided for @pushBlocked.
  ///
  /// In ar, this message translates to:
  /// **'الإشعارات موقوفة من إعدادات جهازك أو متصفحك. فعّلها من هناك لتصلك التحديثات.'**
  String get pushBlocked;

  /// No description provided for @privacy.
  ///
  /// In ar, this message translates to:
  /// **'سياسة الخصوصية'**
  String get privacy;

  /// No description provided for @privacyIntro.
  ///
  /// In ar, this message translates to:
  /// **'يوضح هذا النص ما يحفظه تطبيق مركز الحطاب عنك، ولماذا، وكيف تحذفه.'**
  String get privacyIntro;

  /// No description provided for @privacyDataTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما نحفظه'**
  String get privacyDataTitle;

  /// No description provided for @privacyData.
  ///
  /// In ar, this message translates to:
  /// **'اسمك ورقم هاتفك وصورتك الشخصية إن أضفتها، وسياراتك وصورها، وحجوزاتك وطلباتك وسجل الأعمال المنجزة لسياراتك وعدد زياراتك وحالة الولاء والكوبونات ومواعيد تذكيرك، ومن دعاك من أصدقائك، وإعجاباتك وتعليقاتك، وتقييماتك التي يراها المركز. كلمة المرور تُحفظ مشفّرة ولا يستطيع أحد في المركز قراءتها.'**
  String get privacyData;

  /// No description provided for @privacyDeliveryTitle.
  ///
  /// In ar, this message translates to:
  /// **'عنوان التوصيل والموقع'**
  String get privacyDeliveryTitle;

  /// No description provided for @privacyDelivery.
  ///
  /// In ar, this message translates to:
  /// **'نطلب موقع جهازك فقط عندما تضغط زر تحديد الموقع لطلب توصيل. نحفظ العنوان والموقع مع الطلب، ثم نحذفهما تلقائياً بعد انتهائه بمدة. لا نتتبع موقعك.'**
  String get privacyDelivery;

  /// No description provided for @privacyUseTitle.
  ///
  /// In ar, this message translates to:
  /// **'كيف نستخدمها'**
  String get privacyUseTitle;

  /// No description provided for @privacyUse.
  ///
  /// In ar, this message translates to:
  /// **'لتنفيذ حجوزاتك وطلباتك، ومتابعة صيانة سياراتك، وإخبارك بالتحديثات. لا نرسل العروض إلا إذا وافقت. لا نبيع بياناتك، ولا نعرض إعلانات.'**
  String get privacyUse;

  /// No description provided for @privacySharingTitle.
  ///
  /// In ar, this message translates to:
  /// **'من يعالجها معنا'**
  String get privacySharingTitle;

  /// No description provided for @privacySharing.
  ///
  /// In ar, this message translates to:
  /// **'تُحفظ البيانات لدى Supabase، ويُنشر موقعنا عبر Cloudflare، وقد يتأكد Cloudflare عند تسجيل الدخول أنك لست برنامجًا آليًا. عند تفعيل الإشعارات يستلم OneSignal وخدمات Google وApple والمتصفح نص الإشعار ومعرّفاً لجهازك. عند فتح الخريطة تُطلب صورها من مزوّد خرائط. وإذا فتحت واتساب تنطبق سياسته.'**
  String get privacySharing;

  /// No description provided for @privacyDeleteTitle.
  ///
  /// In ar, this message translates to:
  /// **'حذف حسابك'**
  String get privacyDeleteTitle;

  /// No description provided for @privacyDelete.
  ///
  /// In ar, this message translates to:
  /// **'افتح حسابي ثم الملف الشخصي ثم حذف الحساب، من التطبيق أو الموقع. نحذف الاسم والهاتف والعناوين والصور والتعليقات والإعجابات وأرقام اللوحات فوراً. تبقى المبالغ والتواريخ دون ارتباط بك لأن حسابات المركز تعتمد عليها.'**
  String get privacyDelete;

  /// No description provided for @privacyContactTitle.
  ///
  /// In ar, this message translates to:
  /// **'للسؤال عن بياناتك'**
  String get privacyContactTitle;

  /// No description provided for @privacyContact.
  ///
  /// In ar, this message translates to:
  /// **'تواصل مع المركز عبر واتساب أو زره في موقعه.'**
  String get privacyContact;

  /// No description provided for @signUpPrivacy.
  ///
  /// In ar, this message translates to:
  /// **'بإنشاء الحساب أنت موافق على سياسة الخصوصية.'**
  String get signUpPrivacy;

  /// No description provided for @wasPrice.
  ///
  /// In ar, this message translates to:
  /// **'السعر السابق {price}'**
  String wasPrice(String price);

  /// No description provided for @discount.
  ///
  /// In ar, this message translates to:
  /// **'خصم {percent}٪'**
  String discount(int percent);

  /// No description provided for @pauseSlides.
  ///
  /// In ar, this message translates to:
  /// **'إيقاف الحركة'**
  String get pauseSlides;

  /// No description provided for @playSlides.
  ///
  /// In ar, this message translates to:
  /// **'تشغيل الحركة'**
  String get playSlides;

  /// No description provided for @previousSlide.
  ///
  /// In ar, this message translates to:
  /// **'العرض السابق'**
  String get previousSlide;

  /// No description provided for @nextSlide.
  ///
  /// In ar, this message translates to:
  /// **'العرض التالي'**
  String get nextSlide;

  /// No description provided for @installApp.
  ///
  /// In ar, this message translates to:
  /// **'تثبيت التطبيق'**
  String get installApp;

  /// No description provided for @installTitle.
  ///
  /// In ar, this message translates to:
  /// **'ثبّت تطبيق المركز على هاتفك'**
  String get installTitle;

  /// No description provided for @installMessage.
  ///
  /// In ar, this message translates to:
  /// **'يفتح من الشاشة الرئيسية بلمسة واحدة، وتصلك إشعارات حجوزاتك وطلباتك.'**
  String get installMessage;

  /// No description provided for @install.
  ///
  /// In ar, this message translates to:
  /// **'تثبيت'**
  String get install;

  /// No description provided for @installHow.
  ///
  /// In ar, this message translates to:
  /// **'طريقة التثبيت'**
  String get installHow;

  /// No description provided for @later.
  ///
  /// In ar, this message translates to:
  /// **'لاحقاً'**
  String get later;

  /// No description provided for @gotIt.
  ///
  /// In ar, this message translates to:
  /// **'فهمت'**
  String get gotIt;

  /// No description provided for @installIos1.
  ///
  /// In ar, this message translates to:
  /// **'اضغط زر المشاركة في المتصفح. قد تجده داخل زر النقاط الثلاث.'**
  String get installIos1;

  /// No description provided for @installIos2.
  ///
  /// In ar, this message translates to:
  /// **'اختر «إضافة إلى الشاشة الرئيسية» ثم «إضافة».'**
  String get installIos2;

  /// No description provided for @installIos3.
  ///
  /// In ar, this message translates to:
  /// **'افتح التطبيق من أيقونته الجديدة ثم فعّل الإشعارات.'**
  String get installIos3;

  /// No description provided for @installAndroid1.
  ///
  /// In ar, this message translates to:
  /// **'افتح قائمة المتصفح (النقاط الثلاث أو الخطوط الثلاثة).'**
  String get installAndroid1;

  /// No description provided for @installAndroid2.
  ///
  /// In ar, this message translates to:
  /// **'اختر «تثبيت التطبيق» أو «إضافة إلى الشاشة الرئيسية».'**
  String get installAndroid2;

  /// No description provided for @installAndroid3.
  ///
  /// In ar, this message translates to:
  /// **'افتح التطبيق من أيقونته الجديدة.'**
  String get installAndroid3;

  /// No description provided for @installInApp1.
  ///
  /// In ar, this message translates to:
  /// **'أنت تتصفح من داخل تطبيق آخر، ولا يمكن التثبيت من هنا.'**
  String get installInApp1;

  /// No description provided for @installInApp2.
  ///
  /// In ar, this message translates to:
  /// **'افتح قائمة هذه الصفحة واختر الفتح في المتصفح، مثل Safari أو Chrome.'**
  String get installInApp2;

  /// No description provided for @installInApp3.
  ///
  /// In ar, this message translates to:
  /// **'سيظهر لك اقتراح التثبيت هناك.'**
  String get installInApp3;

  /// No description provided for @pushTitle.
  ///
  /// In ar, this message translates to:
  /// **'فعّل الإشعارات'**
  String get pushTitle;

  /// No description provided for @linkVisits.
  ///
  /// In ar, this message translates to:
  /// **'ربط زياراتي السابقة'**
  String get linkVisits;

  /// No description provided for @oilTitle.
  ///
  /// In ar, this message translates to:
  /// **'موعد تبديل الزيت'**
  String get oilTitle;

  /// No description provided for @oilOther.
  ///
  /// In ar, this message translates to:
  /// **'سيارة أخرى'**
  String get oilOther;

  /// No description provided for @oilOff.
  ///
  /// In ar, this message translates to:
  /// **'التذكير متوقف'**
  String get oilOff;

  /// No description provided for @oilRemind.
  ///
  /// In ar, this message translates to:
  /// **'ذكّرني قبل الموعد'**
  String get oilRemind;

  /// No description provided for @oilRemindHelp.
  ///
  /// In ar, this message translates to:
  /// **'إشعار قبل 7 أيام، وقبل يوم واحد، وفي يوم الموعد.'**
  String get oilRemindHelp;

  /// No description provided for @oilEdit.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الموعد'**
  String get oilEdit;

  /// No description provided for @oilDate.
  ///
  /// In ar, this message translates to:
  /// **'موعد التبديل القادم'**
  String get oilDate;

  /// No description provided for @includes.
  ///
  /// In ar, this message translates to:
  /// **'تشمل الخدمة'**
  String get includes;

  /// No description provided for @chooseServiceFirst.
  ///
  /// In ar, this message translates to:
  /// **'اختر خدمة واحدة على الأقل.'**
  String get chooseServiceFirst;

  /// No description provided for @chooseVehicleFirst.
  ///
  /// In ar, this message translates to:
  /// **'أضف سيارتك لتكمل الحجز.'**
  String get chooseVehicleFirst;

  /// No description provided for @chooseTimeFirst.
  ///
  /// In ar, this message translates to:
  /// **'اختر الوقت.'**
  String get chooseTimeFirst;

  /// No description provided for @tabAll.
  ///
  /// In ar, this message translates to:
  /// **'الكل'**
  String get tabAll;

  /// No description provided for @tabActive.
  ///
  /// In ar, this message translates to:
  /// **'قيد التنفيذ'**
  String get tabActive;

  /// No description provided for @tabDone.
  ///
  /// In ar, this message translates to:
  /// **'مكتملة'**
  String get tabDone;

  /// No description provided for @nothingInTab.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد شيء هنا الآن.'**
  String get nothingInTab;

  /// No description provided for @bookAgain.
  ///
  /// In ar, this message translates to:
  /// **'احجز مرة أخرى'**
  String get bookAgain;

  /// No description provided for @rateBooking.
  ///
  /// In ar, this message translates to:
  /// **'كيف كانت خدمتنا؟'**
  String get rateBooking;

  /// No description provided for @rateOrder.
  ///
  /// In ar, this message translates to:
  /// **'كيف كان طلبك؟'**
  String get rateOrder;

  /// No description provided for @rateMessage.
  ///
  /// In ar, this message translates to:
  /// **'رأيك يصل إلى إدارة المركز ويساعدنا على التحسّن.'**
  String get rateMessage;

  /// No description provided for @rateComment.
  ///
  /// In ar, this message translates to:
  /// **'أخبرنا المزيد (اختياري)'**
  String get rateComment;

  /// No description provided for @rateSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال التقييم'**
  String get rateSend;

  /// No description provided for @rateThanks.
  ///
  /// In ar, this message translates to:
  /// **'شكرًا لك. وصل تقييمك إلى المركز.'**
  String get rateThanks;

  /// No description provided for @yourReview.
  ///
  /// In ar, this message translates to:
  /// **'تقييمك'**
  String get yourReview;

  /// No description provided for @rateNow.
  ///
  /// In ar, this message translates to:
  /// **'قيّم الآن'**
  String get rateNow;

  /// No description provided for @coupon.
  ///
  /// In ar, this message translates to:
  /// **'كوبون الخصم'**
  String get coupon;

  /// No description provided for @couponApply.
  ///
  /// In ar, this message translates to:
  /// **'تطبيق'**
  String get couponApply;

  /// No description provided for @couponRemove.
  ///
  /// In ar, this message translates to:
  /// **'إزالة الكوبون'**
  String get couponRemove;

  /// No description provided for @favorites.
  ///
  /// In ar, this message translates to:
  /// **'المفضلة'**
  String get favorites;

  /// No description provided for @favoriteAdd.
  ///
  /// In ar, this message translates to:
  /// **'أعجبني'**
  String get favoriteAdd;

  /// No description provided for @favoriteRemove.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء الإعجاب'**
  String get favoriteRemove;

  /// No description provided for @favoritesEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد منتجات محفوظة'**
  String get favoritesEmptyTitle;

  /// No description provided for @favoritesEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'المنتجات التي تضغط قلبها تجدها هنا. نخبرك عندما تتوفر أو ينخفض سعرها.'**
  String get favoritesEmptyMessage;

  /// No description provided for @historyDocument.
  ///
  /// In ar, this message translates to:
  /// **'سجل الصيانة'**
  String get historyDocument;

  /// No description provided for @historyShare.
  ///
  /// In ar, this message translates to:
  /// **'حفظ أو مشاركة PDF'**
  String get historyShare;

  /// No description provided for @historyOpen.
  ///
  /// In ar, this message translates to:
  /// **'عرض السجل وتنزيله'**
  String get historyOpen;

  /// No description provided for @historyTotal.
  ///
  /// In ar, this message translates to:
  /// **'مجموع المدفوع'**
  String get historyTotal;

  /// No description provided for @plate.
  ///
  /// In ar, this message translates to:
  /// **'رقم اللوحة'**
  String get plate;

  /// No description provided for @pushFailed.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر تشغيل الإشعارات الخارجية على هذا الجهاز الآن. تبقى كل الإشعارات في هذه الصفحة. أعد فتح التطبيق، وإن استمرت المشكلة فأخبر المركز.'**
  String get pushFailed;

  /// No description provided for @pushUnsupported.
  ///
  /// In ar, this message translates to:
  /// **'هذا المتصفح لا يدعم الإشعارات الخارجية. ثبّت التطبيق على هاتفك أو افتحه من Chrome.'**
  String get pushUnsupported;

  /// No description provided for @ourServices.
  ///
  /// In ar, this message translates to:
  /// **'خدماتنا'**
  String get ourServices;

  /// No description provided for @oilDaysLeft.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{موعد التبديل اليوم} =1{بقي يوم واحد} =2{بقي يومان} few{بقيت {count} أيام} other{بقي {count} يومًا}}'**
  String oilDaysLeft(int count);

  /// No description provided for @oilDaysLate.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{تأخر يومًا واحدًا} =2{تأخر يومين} few{تأخر {count} أيام} other{تأخر {count} يومًا}}'**
  String oilDaysLate(int count);

  /// No description provided for @oilDueOn.
  ///
  /// In ar, this message translates to:
  /// **'الموعد القادم: {date}'**
  String oilDueOn(String date);

  /// No description provided for @oilLast.
  ///
  /// In ar, this message translates to:
  /// **'آخر تبديل: {date}'**
  String oilLast(String date);

  /// No description provided for @endsInDays.
  ///
  /// In ar, this message translates to:
  /// **'ينتهي خلال {days} ي {hours} س'**
  String endsInDays(String days, String hours);

  /// No description provided for @endsInHours.
  ///
  /// In ar, this message translates to:
  /// **'ينتهي خلال {hours} س {minutes} د'**
  String endsInHours(String hours, String minutes);

  /// No description provided for @moreItems.
  ///
  /// In ar, this message translates to:
  /// **'و{count} أخرى'**
  String moreItems(String count);

  /// No description provided for @stars.
  ///
  /// In ar, this message translates to:
  /// **'{count} من 5'**
  String stars(String count);

  /// No description provided for @historyMade.
  ///
  /// In ar, this message translates to:
  /// **'أُنشئ في {date}'**
  String historyMade(String date);

  /// No description provided for @back.
  ///
  /// In ar, this message translates to:
  /// **'رجوع'**
  String get back;

  /// No description provided for @searchAll.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن خدمة أو منتج'**
  String get searchAll;

  /// No description provided for @searchNothing.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد نتائج لهذا البحث.'**
  String get searchNothing;

  /// No description provided for @products.
  ///
  /// In ar, this message translates to:
  /// **'المنتجات'**
  String get products;

  /// No description provided for @nextVisit.
  ///
  /// In ar, this message translates to:
  /// **'موعدك القادم'**
  String get nextVisit;

  /// No description provided for @today.
  ///
  /// In ar, this message translates to:
  /// **'اليوم'**
  String get today;

  /// No description provided for @tomorrow.
  ///
  /// In ar, this message translates to:
  /// **'غدًا'**
  String get tomorrow;

  /// No description provided for @inDays.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =2{بعد يومين} few{بعد {count} أيام} other{بعد {count} يومًا}}'**
  String inDays(int count);

  /// No description provided for @inHours.
  ///
  /// In ar, this message translates to:
  /// **'بعد {hours} س {minutes} د'**
  String inHours(String hours, String minutes);

  /// No description provided for @inMinutes.
  ///
  /// In ar, this message translates to:
  /// **'بعد {minutes} د'**
  String inMinutes(String minutes);

  /// No description provided for @nowDue.
  ///
  /// In ar, this message translates to:
  /// **'حان الموعد'**
  String get nowDue;

  /// No description provided for @directions.
  ///
  /// In ar, this message translates to:
  /// **'الاتجاهات'**
  String get directions;

  /// No description provided for @changeTime.
  ///
  /// In ar, this message translates to:
  /// **'تغيير الموعد'**
  String get changeTime;

  /// No description provided for @timeChanged.
  ///
  /// In ar, this message translates to:
  /// **'تغيّر موعدك. سنخبرك عند تأكيده.'**
  String get timeChanged;

  /// No description provided for @currentTime.
  ///
  /// In ar, this message translates to:
  /// **'الموعد الحالي: {time}'**
  String currentTime(String time);

  /// No description provided for @quickBooking.
  ///
  /// In ar, this message translates to:
  /// **'حجز سريع'**
  String get quickBooking;

  /// No description provided for @nearestTimes.
  ///
  /// In ar, this message translates to:
  /// **'أقرب المواعيد'**
  String get nearestTimes;

  /// No description provided for @otherTime.
  ///
  /// In ar, this message translates to:
  /// **'وقت آخر'**
  String get otherTime;

  /// No description provided for @addService.
  ///
  /// In ar, this message translates to:
  /// **'إضافة خدمة أخرى'**
  String get addService;

  /// No description provided for @noNearest.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد مواعيد قريبة. اختر يومًا آخر.'**
  String get noNearest;

  /// No description provided for @extraTitle.
  ///
  /// In ar, this message translates to:
  /// **'عمل إضافي مقترح'**
  String get extraTitle;

  /// No description provided for @extraMessage.
  ///
  /// In ar, this message translates to:
  /// **'لن ننفّذه إلا بموافقتك.'**
  String get extraMessage;

  /// No description provided for @extraAccept.
  ///
  /// In ar, this message translates to:
  /// **'موافق'**
  String get extraAccept;

  /// No description provided for @extraDecline.
  ///
  /// In ar, this message translates to:
  /// **'لا أريده'**
  String get extraDecline;

  /// No description provided for @extraWaiting.
  ///
  /// In ar, this message translates to:
  /// **'بانتظار موافقتك على عمل إضافي'**
  String get extraWaiting;

  /// No description provided for @extraStatus.
  ///
  /// In ar, this message translates to:
  /// **'{status, select, waiting{بانتظار ردك} accepted{وافقت عليه} declined{رفضته} withdrawn{سحبه المركز} other{{status}}}'**
  String extraStatus(String status);

  /// No description provided for @likes.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا إعجابات} =1{إعجاب واحد} =2{إعجابان} few{{count} إعجابات} other{{count} إعجابًا}}'**
  String likes(int count);

  /// No description provided for @comments.
  ///
  /// In ar, this message translates to:
  /// **'التعليقات'**
  String get comments;

  /// No description provided for @commentsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا تعليقات} =1{تعليق واحد} =2{تعليقان} few{{count} تعليقات} other{{count} تعليقًا}}'**
  String commentsCount(int count);

  /// No description provided for @commentsClosed.
  ///
  /// In ar, this message translates to:
  /// **'التعليقات مغلقة.'**
  String get commentsClosed;

  /// No description provided for @commentsEmpty.
  ///
  /// In ar, this message translates to:
  /// **'كن أول من يعلّق.'**
  String get commentsEmpty;

  /// No description provided for @commentWrite.
  ///
  /// In ar, this message translates to:
  /// **'اكتب تعليقًا'**
  String get commentWrite;

  /// No description provided for @commentSignIn.
  ///
  /// In ar, this message translates to:
  /// **'سجّل الدخول لتعلّق'**
  String get commentSignIn;

  /// No description provided for @commentSend.
  ///
  /// In ar, this message translates to:
  /// **'إرسال'**
  String get commentSend;

  /// No description provided for @reply.
  ///
  /// In ar, this message translates to:
  /// **'رد'**
  String get reply;

  /// No description provided for @replyTo.
  ///
  /// In ar, this message translates to:
  /// **'الرد على {name}'**
  String replyTo(String name);

  /// No description provided for @commentDelete.
  ///
  /// In ar, this message translates to:
  /// **'حذف التعليق'**
  String get commentDelete;

  /// No description provided for @commentDeleteMessage.
  ///
  /// In ar, this message translates to:
  /// **'تُحذف الردود عليه معه.'**
  String get commentDeleteMessage;

  /// No description provided for @centreBadge.
  ///
  /// In ar, this message translates to:
  /// **'المركز'**
  String get centreBadge;

  /// No description provided for @someone.
  ///
  /// In ar, this message translates to:
  /// **'زبون'**
  String get someone;

  /// No description provided for @avatarChoose.
  ///
  /// In ar, this message translates to:
  /// **'اختيار صورة شخصية'**
  String get avatarChoose;

  /// No description provided for @avatarRemove.
  ///
  /// In ar, this message translates to:
  /// **'إزالة الصورة'**
  String get avatarRemove;

  /// No description provided for @about.
  ///
  /// In ar, this message translates to:
  /// **'عن المركز'**
  String get about;

  /// No description provided for @aboutDefault.
  ///
  /// In ar, this message translates to:
  /// **'مركز الحطاب لخدمة السيارات: تبديل الزيت والصيانة والإطارات والإكسسوارات في مكان واحد.'**
  String get aboutDefault;

  /// No description provided for @workingHours.
  ///
  /// In ar, this message translates to:
  /// **'أوقات العمل'**
  String get workingHours;

  /// No description provided for @closed.
  ///
  /// In ar, this message translates to:
  /// **'مغلق'**
  String get closed;

  /// No description provided for @version.
  ///
  /// In ar, this message translates to:
  /// **'الإصدار {number}'**
  String version(String number);

  /// No description provided for @photoCredits.
  ///
  /// In ar, this message translates to:
  /// **'صور: {names} (CC BY 2.0، بعد التعديل)'**
  String photoCredits(String names);

  /// No description provided for @level.
  ///
  /// In ar, this message translates to:
  /// **'{level, select, silver{فضي} gold{ذهبي} diamond{ماسي} other{جديد}}'**
  String level(String level);

  /// No description provided for @levelTitle.
  ///
  /// In ar, this message translates to:
  /// **'مستواك'**
  String get levelTitle;

  /// No description provided for @visitsCount.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا زيارات بعد} =1{زيارة واحدة} =2{زيارتان} few{{count} زيارات} other{{count} زيارة}}'**
  String visitsCount(int count);

  /// No description provided for @levelNext.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{بقيت زيارة واحدة إلى المستوى ال{level}} =2{بقيت زيارتان إلى المستوى ال{level}} few{بقيت {count} زيارات إلى المستوى ال{level}} other{بقيت {count} زيارة إلى المستوى ال{level}}}'**
  String levelNext(int count, String level);

  /// No description provided for @myCoupons.
  ///
  /// In ar, this message translates to:
  /// **'كوبوناتي'**
  String get myCoupons;

  /// No description provided for @couponUntil.
  ///
  /// In ar, this message translates to:
  /// **'صالح حتى {date}'**
  String couponUntil(String date);

  /// No description provided for @couponUse.
  ///
  /// In ar, this message translates to:
  /// **'اكتبه عند إتمام الطلب من المتجر.'**
  String get couponUse;

  /// No description provided for @copy.
  ///
  /// In ar, this message translates to:
  /// **'نسخ'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In ar, this message translates to:
  /// **'نُسخ الرمز.'**
  String get copied;

  /// No description provided for @friendTitle.
  ///
  /// In ar, this message translates to:
  /// **'ادعُ صديقًا'**
  String get friendTitle;

  /// No description provided for @friendMessage.
  ///
  /// In ar, this message translates to:
  /// **'عندما ينجز صديقك أول خدمة يحصل كل منكما على كوبون بقيمة {amount}.'**
  String friendMessage(String amount);

  /// No description provided for @friendShare.
  ///
  /// In ar, this message translates to:
  /// **'مشاركة الدعوة'**
  String get friendShare;

  /// No description provided for @friendText.
  ///
  /// In ar, this message translates to:
  /// **'سجّل في مركز الحطاب من هذا الرابط واحصل على كوبون بقيمة {amount} بعد أول خدمة: {link}'**
  String friendText(String amount, String link);

  /// No description provided for @friendCode.
  ///
  /// In ar, this message translates to:
  /// **'رمز صديقك (اختياري)'**
  String get friendCode;

  /// No description provided for @invitedTitle.
  ///
  /// In ar, this message translates to:
  /// **'حسابك جاهز'**
  String get invitedTitle;

  /// No description provided for @invitedMessage.
  ///
  /// In ar, this message translates to:
  /// **'أهلًا {name}. اختر كلمة مرور لتفتح حسابك وتجد فيه سياراتك وخدماتك.'**
  String invitedMessage(String name);

  /// No description provided for @invitedSignIn.
  ///
  /// In ar, this message translates to:
  /// **'لهذا الرقم حساب. اكتب كلمة مروره لتنتقل إليه سياراتك وخدماتك.'**
  String get invitedSignIn;

  /// No description provided for @invitedOpen.
  ///
  /// In ar, this message translates to:
  /// **'فتح حسابي'**
  String get invitedOpen;

  /// No description provided for @invitedInvalid.
  ///
  /// In ar, this message translates to:
  /// **'انتهت صلاحية رابط الدعوة أو استُخدم من قبل. إذا فتحت حسابك فسجّل الدخول، أو اطلب من المركز رابطًا جديدًا.'**
  String get invitedInvalid;

  /// No description provided for @fitsYourCar.
  ///
  /// In ar, this message translates to:
  /// **'يناسب سيارتك {car}'**
  String fitsYourCar(String car);

  /// No description provided for @fitsBadge.
  ///
  /// In ar, this message translates to:
  /// **'يناسب سيارتك'**
  String get fitsBadge;

  /// No description provided for @allProducts.
  ///
  /// In ar, this message translates to:
  /// **'كل المنتجات'**
  String get allProducts;

  /// No description provided for @privacyPublicTitle.
  ///
  /// In ar, this message translates to:
  /// **'ما يراه الجميع'**
  String get privacyPublicTitle;

  /// No description provided for @privacyPublic.
  ///
  /// In ar, this message translates to:
  /// **'إذا كتبت تعليقًا فسيظهر للجميع مع اسمك وصورتك الشخصية. يمكنك حذف تعليقك متى شئت. أما الإعجاب فيظهر عدده فقط دون اسمك.'**
  String get privacyPublic;

  /// No description provided for @book.
  ///
  /// In ar, this message translates to:
  /// **'احجز'**
  String get book;

  /// No description provided for @chooseService.
  ///
  /// In ar, this message translates to:
  /// **'اختر خدمتك'**
  String get chooseService;

  /// No description provided for @levelHere.
  ///
  /// In ar, this message translates to:
  /// **'أنت هنا'**
  String get levelHere;

  /// No description provided for @levelReached.
  ///
  /// In ar, this message translates to:
  /// **'وصلت إليه'**
  String get levelReached;

  /// No description provided for @sounds.
  ///
  /// In ar, this message translates to:
  /// **'الأصوات'**
  String get sounds;

  /// No description provided for @soundsHint.
  ///
  /// In ar, this message translates to:
  /// **'عند إرسال حجز أو طلب، والإعجاب، وتقدّم عدّاد الولاء'**
  String get soundsHint;

  /// No description provided for @couponCheckTotal.
  ///
  /// In ar, this message translates to:
  /// **'طُبّق الكوبون. راجع المجموع ثم أرسل الطلب.'**
  String get couponCheckTotal;

  /// No description provided for @carHello.
  ///
  /// In ar, this message translates to:
  /// **'أهلًا بك'**
  String get carHello;

  /// No description provided for @carNoneTitle.
  ///
  /// In ar, this message translates to:
  /// **'أضف سيارتك'**
  String get carNoneTitle;

  /// No description provided for @carNoneMessage.
  ///
  /// In ar, this message translates to:
  /// **'لنعرض لك ما يناسبها ونذكّرك بموعد الزيت'**
  String get carNoneMessage;

  /// No description provided for @carAddMine.
  ///
  /// In ar, this message translates to:
  /// **'إضافة سيارتي'**
  String get carAddMine;

  /// No description provided for @carAddOther.
  ///
  /// In ar, this message translates to:
  /// **'إضافة سيارة أخرى'**
  String get carAddOther;

  /// No description provided for @carAddPhoto.
  ///
  /// In ar, this message translates to:
  /// **'إضافة صورة'**
  String get carAddPhoto;

  /// No description provided for @carSwitch.
  ///
  /// In ar, this message translates to:
  /// **'تبديل'**
  String get carSwitch;

  /// No description provided for @carPlateCountry.
  ///
  /// In ar, this message translates to:
  /// **'العراق'**
  String get carPlateCountry;

  /// No description provided for @carLastVisit.
  ///
  /// In ar, this message translates to:
  /// **'آخر زيارة'**
  String get carLastVisit;

  /// No description provided for @carNoVisit.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد زيارة بعد'**
  String get carNoVisit;

  /// No description provided for @carNextOil.
  ///
  /// In ar, this message translates to:
  /// **'الزيت القادم'**
  String get carNextOil;

  /// No description provided for @carNoOil.
  ///
  /// In ar, this message translates to:
  /// **'بعد أول تبديل'**
  String get carNoOil;

  /// No description provided for @carHistory.
  ///
  /// In ar, this message translates to:
  /// **'السجل'**
  String get carHistory;

  /// No description provided for @carServices.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =0{لا خدمات بعد} =1{خدمة واحدة} =2{خدمتان} few{{count} خدمات} other{{count} خدمة}}'**
  String carServices(int count);

  /// No description provided for @carFits.
  ///
  /// In ar, this message translates to:
  /// **'مناسب لسيارتك'**
  String get carFits;

  /// No description provided for @carOilSoon.
  ///
  /// In ar, this message translates to:
  /// **'حان موعده قريبًا'**
  String get carOilSoon;

  /// No description provided for @carOilLate.
  ///
  /// In ar, this message translates to:
  /// **'فات موعده'**
  String get carOilLate;

  /// No description provided for @carMine.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{سيارتي} =2{سياراتي: سيارتان} few{سياراتي: {count} سيارات} other{سياراتي: {count} سيارة}}'**
  String carMine(int count);

  /// No description provided for @carBookThis.
  ///
  /// In ar, this message translates to:
  /// **'احجز لهذه السيارة'**
  String get carBookThis;

  /// No description provided for @carNoPhoto.
  ///
  /// In ar, this message translates to:
  /// **'لم تُضف صورة بعد'**
  String get carNoPhoto;
}

class _CustomerL10nDelegate extends LocalizationsDelegate<CustomerL10n> {
  const _CustomerL10nDelegate();

  @override
  Future<CustomerL10n> load(Locale locale) {
    return SynchronousFuture<CustomerL10n>(lookupCustomerL10n(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_CustomerL10nDelegate old) => false;
}

CustomerL10n lookupCustomerL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return CustomerL10nAr();
    case 'en':
      return CustomerL10nEn();
  }

  throw FlutterError(
    'CustomerL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
