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

  /// No description provided for @openSourceLicenses.
  ///
  /// In ar, this message translates to:
  /// **'تراخيص البرمجيات'**
  String get openSourceLicenses;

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

  /// No description provided for @connectionInactive.
  ///
  /// In ar, this message translates to:
  /// **'إعدادات الخادم موجودة، ولم يُفعَّل الاتصال بعد.'**
  String get connectionInactive;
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
