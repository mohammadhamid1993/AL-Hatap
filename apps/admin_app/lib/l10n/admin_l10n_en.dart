// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'admin_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AdminL10nEn extends AdminL10n {
  AdminL10nEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Al-Hatap Admin';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get bookings => 'Bookings';

  @override
  String get orders => 'Orders';

  @override
  String get services => 'Services';

  @override
  String get products => 'Products';

  @override
  String get inventory => 'Inventory';

  @override
  String get customers => 'Customers';

  @override
  String get offers => 'Offers';

  @override
  String get reports => 'Reports';

  @override
  String get sectionEmptyTitle => 'No data to show';

  @override
  String get sectionEmptyMessage =>
      'This section\'s data will appear once the panel is connected to the server.';
}
