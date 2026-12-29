import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'shared_l10n_ar.dart';
import 'shared_l10n_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of SharedL10n
/// returned by `SharedL10n.of(context)`.
///
/// Applications need to include `SharedL10n.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/shared_l10n.dart';
///
/// return MaterialApp(
///   localizationsDelegates: SharedL10n.localizationsDelegates,
///   supportedLocales: SharedL10n.supportedLocales,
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
/// be consistent with the languages listed in the SharedL10n.supportedLocales
/// property.
abstract class SharedL10n {
  SharedL10n(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static SharedL10n of(BuildContext context) {
    return Localizations.of<SharedL10n>(context, SharedL10n)!;
  }

  static const LocalizationsDelegate<SharedL10n> delegate =
      _SharedL10nDelegate();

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

  /// No description provided for @centerName.
  ///
  /// In ar, this message translates to:
  /// **'مركز الحطاب لخدمة السيارات'**
  String get centerName;

  /// No description provided for @settings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get language;

  /// No description provided for @appearance.
  ///
  /// In ar, this message translates to:
  /// **'المظهر'**
  String get appearance;

  /// No description provided for @appearanceDark.
  ///
  /// In ar, this message translates to:
  /// **'داكن'**
  String get appearanceDark;

  /// No description provided for @appearanceLight.
  ///
  /// In ar, this message translates to:
  /// **'نهاري'**
  String get appearanceLight;

  /// No description provided for @settingNotSaved.
  ///
  /// In ar, this message translates to:
  /// **'طُبّق التغيير، لكن تعذّر حفظه على هذا الجهاز.'**
  String get settingNotSaved;

  /// No description provided for @notFoundTitle.
  ///
  /// In ar, this message translates to:
  /// **'هذه الصفحة غير موجودة'**
  String get notFoundTitle;

  /// No description provided for @notFoundMessage.
  ///
  /// In ar, this message translates to:
  /// **'قد يكون الرابط قديمًا أو مكتوبًا بشكل غير صحيح.'**
  String get notFoundMessage;

  /// No description provided for @backToHome.
  ///
  /// In ar, this message translates to:
  /// **'العودة إلى الرئيسية'**
  String get backToHome;

  /// No description provided for @connectionMissing.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق غير مربوط بالخادم بعد.'**
  String get connectionMissing;

  /// No description provided for @connectionInvalid.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الخادم غير صالحة: {keys}'**
  String connectionInvalid(String keys);

  /// No description provided for @serverError.
  ///
  /// In ar, this message translates to:
  /// **'{code, select, invalid_phone{رقم الهاتف غير صحيح. اكتبه مثل 07701234567.} invalid_name{اكتب اسمًا من حرفين على الأقل.} invalid_credentials{رقم الهاتف أو كلمة المرور غير صحيحة.} user_already_exists{هذا الرقم مسجّل. سجّل الدخول أو اطلب استعادة كلمة المرور.} weak_password{كلمة المرور قصيرة. استخدم 8 أحرف على الأقل.} same_password{كلمة المرور الجديدة مطابقة للحالية.} over_request_rate_limit{محاولات كثيرة. انتظر قليلًا ثم حاول مجددًا.} invalid_code{الرمز غير صحيح أو انتهت صلاحيته.} mfa_verification_failed{رمز تطبيق المصادقة غير صحيح.} account_blocked{حسابك موقوف. تواصل مع المركز.} not_authenticated{سجّل الدخول أولًا.} forbidden{ليست لديك صلاحية لهذا الإجراء.} not_found{لم يعد هذا العنصر موجودًا.} slot_unavailable{لم يعد هذا الموعد متاحًا. اختر وقتًا آخر.} service_unavailable{إحدى الخدمات المختارة لم تعد متاحة.} too_many_bookings{بلغت الحد الأقصى للحجوزات المفتوحة.} too_late_to_cancel{انتهى وقت تغيير الحجز أو إلغائه من التطبيق. تواصل مع المركز.} vehicle_not_found{السيارة المختارة غير موجودة.} vehicle_has_bookings{لهذه السيارة حجز مفتوح. ألغِ الحجز أولًا.} too_many_vehicles{بلغت الحد الأقصى للسيارات.} invalid_year{سنة الصنع غير صحيحة.} no_reward_available{لا توجد مكافأة متاحة.} reward_not_applicable{المكافأة لتبديل الزيت فقط.} reward_must_be_free{مع المكافأة يكون المبلغ صفرًا.} reward_available{لدى الزبون تبديل زيت مجاني لم يُستخدم.} reward_already_used{استُخدمت المكافأة الناتجة عن هذه العملية، فلا يمكن إلغاؤها.} product_unavailable{أحد المنتجات لم يعد معروضًا. راجع السلة.} price_changed{تغيّر السعر. راجع الإجمالي الجديد ثم أرسل الطلب.} too_many_orders{لديك طلبات كثيرة بانتظار التأكيد.} delivery_unavailable{التوصيل غير متاح لهذه المحافظة.} has_active_orders{لديك طلب أو حجز قيد التنفيذ. يمكن حذف الحساب بعد انتهائه.} is_admin{لا يمكن حذف حساب المدير.} invalid_transition{تغيّرت الحالة. حدّث الصفحة وحاول مجددًا.} insufficient_stock{الكمية في المخزون لا تكفي.} reason_required{اكتب السبب.} invalid_amount{المبلغ غير صحيح.} invalid_quantity{الكمية غير صحيحة.} invalid_value{إحدى القيم غير صحيحة.} invalid_period{الفترة غير صحيحة.} already_exists{هذا العنصر موجود مسبقًا.} already_voided{أُلغيت هذه العملية من قبل.} in_use{لا يمكن الحذف لأن سجلات أخرى تستخدم هذا العنصر. يمكنك تعطيله.} account_exists{لهذا الرقم حساب في التطبيق.} customer_exists{هذا الزبون مسجّل من قبل.} customer_not_found{لم يعد هذا الزبون موجودًا.} order_not_editable{لا يمكن تعديل هذا الطلب.} already_queued{الإشعار بانتظار الإرسال أصلاً.} offer_not_showing{العرض غير معروض الآن. فعّله وتأكد من تاريخه.} already_announced{أُرسل إشعار بهذا العرض من قبل.} file_too_large{الصورة كبيرة. الحد 5 ميغابايت.} coupon_invalid{هذا الكوبون غير صحيح.} coupon_expired{انتهت صلاحية هذا الكوبون.} coupon_minimum{المبلغ أقل من الحد الأدنى لهذا الكوبون.} coupon_already_used{استخدمت هذا الكوبون من قبل.} coupon_used_up{نفد عدد استخدامات هذا الكوبون.} already_reviewed{وصلنا تقييمك من قبل. شكرًا لك.} invalid_date{اختر تاريخًا بعد اليوم.} comments_closed{التعليقات مغلقة.} too_many_attempts{محاولات كثيرة. حاول بعد قليل.} booking_not_movable{لا يمكن تغيير موعد هذا الحجز الآن.} booking_not_open{انتهى هذا الحجز.} already_answered{وصلنا ردك من قبل.} not_a_new_customer{رمز الصديق للزبائن الجدد فقط.} already_invited{استخدمت رمز صديق من قبل.} captcha_failed{تعذّر التحقق من أنك لست برنامجًا آليًا. حاول مجددًا.} no_account{ليس لهذا الزبون حساب في التطبيق.} no_account_with_phone{لا يوجد حساب بهذا الرقم. يجب أن يسجّل الموظف في تطبيق الزبائن أولًا.} is_owner{لا يمكن تغيير صلاحيات المالك.} no_recipients{لا يوجد زبون يصله هذا الإشعار الآن.} invalid_levels{يجب أن يحتاج كل مستوى زيارات أكثر من الذي قبله.} other{تعذّر تنفيذ الطلب. حاول مجددًا.}}'**
  String serverError(String code);

  /// No description provided for @errorNetwork.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال بالإنترنت. حاول مجددًا.'**
  String get errorNetwork;

  /// No description provided for @errorSession.
  ///
  /// In ar, this message translates to:
  /// **'انتهت جلستك. سجّل الدخول من جديد.'**
  String get errorSession;

  /// No description provided for @errorUnexpected.
  ///
  /// In ar, this message translates to:
  /// **'حدث خطأ غير متوقع. حاول مجددًا.'**
  String get errorUnexpected;

  /// No description provided for @retry.
  ///
  /// In ar, this message translates to:
  /// **'إعادة المحاولة'**
  String get retry;

  /// No description provided for @offlineNotice.
  ///
  /// In ar, this message translates to:
  /// **'لا يوجد اتصال. تظهر آخر بيانات محفوظة على هذا الجهاز.'**
  String get offlineNotice;

  /// No description provided for @captchaTitle.
  ///
  /// In ar, this message translates to:
  /// **'لحظة، نتأكد أنك لست روبوتًا'**
  String get captchaTitle;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'إلغاء'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In ar, this message translates to:
  /// **'حذف'**
  String get delete;

  /// No description provided for @saved.
  ///
  /// In ar, this message translates to:
  /// **'تم الحفظ'**
  String get saved;

  /// No description provided for @phone.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get phone;

  /// No description provided for @password.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get password;

  /// No description provided for @showPassword.
  ///
  /// In ar, this message translates to:
  /// **'إظهار كلمة المرور'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In ar, this message translates to:
  /// **'إخفاء كلمة المرور'**
  String get hidePassword;

  /// No description provided for @signIn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get signIn;

  /// No description provided for @signOut.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get signOut;

  /// No description provided for @fieldRequired.
  ///
  /// In ar, this message translates to:
  /// **'هذا الحقل مطلوب'**
  String get fieldRequired;

  /// No description provided for @passwordRule.
  ///
  /// In ar, this message translates to:
  /// **'8 أحرف على الأقل'**
  String get passwordRule;

  /// No description provided for @notConnectedTitle.
  ///
  /// In ar, this message translates to:
  /// **'التطبيق غير جاهز بعد'**
  String get notConnectedTitle;

  /// No description provided for @price.
  ///
  /// In ar, this message translates to:
  /// **'{amount} د.ع'**
  String price(String amount);

  /// No description provided for @free.
  ///
  /// In ar, this message translates to:
  /// **'مجانًا'**
  String get free;

  /// No description provided for @minutes.
  ///
  /// In ar, this message translates to:
  /// **'{count, plural, =1{دقيقة} =2{دقيقتان} few{{count} دقائق} other{{count} دقيقة}}'**
  String minutes(int count);

  /// No description provided for @bookingStatus.
  ///
  /// In ar, this message translates to:
  /// **'{status, select, pending{بانتظار التأكيد} confirmed{مؤكد} in_progress{قيد التنفيذ} completed{مكتمل} cancelled{ملغى} other{{status}}}'**
  String bookingStatus(String status);

  /// No description provided for @orderStatus.
  ///
  /// In ar, this message translates to:
  /// **'{status, select, pending_confirmation{بانتظار التأكيد} preparing{قيد التجهيز} ready_for_pickup{جاهز للاستلام} out_for_delivery{قيد التوصيل} completed{مكتمل} rejected{مرفوض} cancelled{ملغى} other{{status}}}'**
  String orderStatus(String status);

  /// No description provided for @fulfillment.
  ///
  /// In ar, this message translates to:
  /// **'{method, select, delivery{توصيل} pickup{استلام من المركز} other{{method}}}'**
  String fulfillment(String method);

  /// No description provided for @loadMore.
  ///
  /// In ar, this message translates to:
  /// **'عرض المزيد'**
  String get loadMore;

  /// No description provided for @cannotOpen.
  ///
  /// In ar, this message translates to:
  /// **'تعذّر فتح هذا الرابط على جهازك.'**
  String get cannotOpen;

  /// No description provided for @subtotal.
  ///
  /// In ar, this message translates to:
  /// **'المجموع'**
  String get subtotal;

  /// No description provided for @discount.
  ///
  /// In ar, this message translates to:
  /// **'الخصم'**
  String get discount;

  /// No description provided for @discountWithCode.
  ///
  /// In ar, this message translates to:
  /// **'الخصم ({code})'**
  String discountWithCode(String code);

  /// No description provided for @deliveryFee.
  ///
  /// In ar, this message translates to:
  /// **'رسوم التوصيل'**
  String get deliveryFee;

  /// No description provided for @total.
  ///
  /// In ar, this message translates to:
  /// **'الإجمالي'**
  String get total;

  /// No description provided for @payInCash.
  ///
  /// In ar, this message translates to:
  /// **'الدفع نقدًا عند التسليم'**
  String get payInCash;

  /// No description provided for @make.
  ///
  /// In ar, this message translates to:
  /// **'الشركة'**
  String get make;

  /// No description provided for @model.
  ///
  /// In ar, this message translates to:
  /// **'الموديل'**
  String get model;

  /// No description provided for @other.
  ///
  /// In ar, this message translates to:
  /// **'غير موجود في القائمة'**
  String get other;

  /// No description provided for @makeName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الشركة'**
  String get makeName;

  /// No description provided for @modelName.
  ///
  /// In ar, this message translates to:
  /// **'اسم الموديل'**
  String get modelName;

  /// No description provided for @year.
  ///
  /// In ar, this message translates to:
  /// **'سنة الصنع'**
  String get year;

  /// No description provided for @plate.
  ///
  /// In ar, this message translates to:
  /// **'رقم اللوحة'**
  String get plate;

  /// No description provided for @add.
  ///
  /// In ar, this message translates to:
  /// **'إضافة'**
  String get add;

  /// No description provided for @edit.
  ///
  /// In ar, this message translates to:
  /// **'تعديل'**
  String get edit;

  /// No description provided for @close.
  ///
  /// In ar, this message translates to:
  /// **'إغلاق'**
  String get close;

  /// No description provided for @search.
  ///
  /// In ar, this message translates to:
  /// **'بحث'**
  String get search;

  /// No description provided for @unsavedTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم تُحفظ التعديلات'**
  String get unsavedTitle;

  /// No description provided for @unsavedMessage.
  ///
  /// In ar, this message translates to:
  /// **'إذا خرجت الآن فستفقد ما كتبته في هذه الصفحة.'**
  String get unsavedMessage;

  /// No description provided for @unsavedLeave.
  ///
  /// In ar, this message translates to:
  /// **'الخروج دون حفظ'**
  String get unsavedLeave;
}

class _SharedL10nDelegate extends LocalizationsDelegate<SharedL10n> {
  const _SharedL10nDelegate();

  @override
  Future<SharedL10n> load(Locale locale) {
    return SynchronousFuture<SharedL10n>(lookupSharedL10n(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_SharedL10nDelegate old) => false;
}

SharedL10n lookupSharedL10n(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return SharedL10nAr();
    case 'en':
      return SharedL10nEn();
  }

  throw FlutterError(
    'SharedL10n.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
