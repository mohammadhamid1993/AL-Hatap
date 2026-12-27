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

  /// No description provided for @homeTitle.
  ///
  /// In ar, this message translates to:
  /// **'أهلًا بك'**
  String get homeTitle;

  /// No description provided for @homeMessage.
  ///
  /// In ar, this message translates to:
  /// **'تبديل الزيت والصيانة والإطارات والإكسسوارات في مكان واحد.'**
  String get homeMessage;

  /// No description provided for @browseServices.
  ///
  /// In ar, this message translates to:
  /// **'تصفّح الخدمات'**
  String get browseServices;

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
  /// **'ستظهر الخدمات وأسعارها هنا بعد ربط التطبيق بالخادم.'**
  String get servicesEmptyMessage;

  /// No description provided for @storeEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد منتجات لعرضها'**
  String get storeEmptyTitle;

  /// No description provided for @storeEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'ستظهر المنتجات هنا بعد ربط التطبيق بالخادم.'**
  String get storeEmptyMessage;

  /// No description provided for @bookingsEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لا توجد حجوزات'**
  String get bookingsEmptyTitle;

  /// No description provided for @bookingsEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'ستتمكن من حجز موعد ومتابعته هنا بعد ربط التطبيق بالخادم.'**
  String get bookingsEmptyMessage;

  /// No description provided for @accountEmptyTitle.
  ///
  /// In ar, this message translates to:
  /// **'لم تسجّل الدخول'**
  String get accountEmptyTitle;

  /// No description provided for @accountEmptyMessage.
  ///
  /// In ar, this message translates to:
  /// **'سيتوفر إنشاء الحساب وتسجيل الدخول بعد ربط التطبيق بالخادم.'**
  String get accountEmptyMessage;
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
