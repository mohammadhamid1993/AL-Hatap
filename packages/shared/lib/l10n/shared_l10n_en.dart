// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'shared_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SharedL10nEn extends SharedL10n {
  SharedL10nEn([String locale = 'en']) : super(locale);

  @override
  String get centerName => 'Al-Hatap Auto Service Center';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get appearance => 'Appearance';

  @override
  String get appearanceDark => 'Dark';

  @override
  String get appearanceLight => 'Light';

  @override
  String get settingNotSaved =>
      'The change is applied, but it couldn\'t be saved on this device.';

  @override
  String get openSourceLicenses => 'Software licenses';

  @override
  String get notFoundTitle => 'This page doesn\'t exist';

  @override
  String get notFoundMessage => 'The link may be old or mistyped.';

  @override
  String get backToHome => 'Back to home';

  @override
  String get connectionMissing => 'The app isn\'t connected to a server yet.';

  @override
  String connectionInvalid(String keys) {
    return 'Server settings are invalid: $keys';
  }

  @override
  String get connectionInactive =>
      'Server settings are present, but the connection isn\'t active yet.';
}
