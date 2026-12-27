// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'customer_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CustomerL10nEn extends CustomerL10n {
  CustomerL10nEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Al-Hatap';

  @override
  String get home => 'Home';

  @override
  String get services => 'Services';

  @override
  String get store => 'Store';

  @override
  String get bookings => 'Bookings';

  @override
  String get account => 'Account';

  @override
  String get homeTitle => 'Welcome';

  @override
  String get homeMessage =>
      'Oil changes, maintenance, tires and accessories in one place.';

  @override
  String get browseServices => 'Browse services';

  @override
  String get openStore => 'Open the store';

  @override
  String get servicesEmptyTitle => 'No services to show';

  @override
  String get servicesEmptyMessage =>
      'Services and prices will appear here once the app is connected to the server.';

  @override
  String get storeEmptyTitle => 'No products to show';

  @override
  String get storeEmptyMessage =>
      'Products will appear here once the app is connected to the server.';

  @override
  String get bookingsEmptyTitle => 'No bookings';

  @override
  String get bookingsEmptyMessage =>
      'You\'ll be able to book and follow appointments here once the app is connected to the server.';

  @override
  String get accountEmptyTitle => 'You\'re not signed in';

  @override
  String get accountEmptyMessage =>
      'Sign-up and sign-in will be available once the app is connected to the server.';
}
