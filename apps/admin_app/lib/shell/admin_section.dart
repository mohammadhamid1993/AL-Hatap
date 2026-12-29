import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../l10n/admin_l10n.dart';

/// Sections of the panel, in navigation order.
enum AdminSection {
  dashboard('/', Icons.space_dashboard_outlined, Icons.space_dashboard),
  bookings('/bookings', Icons.event_outlined, Icons.event),
  orders('/orders', Icons.receipt_long_outlined, Icons.receipt_long),
  services('/services', Icons.car_repair_outlined, Icons.car_repair),
  products('/products', Icons.sell_outlined, Icons.sell),
  inventory('/inventory', Icons.inventory_2_outlined, Icons.inventory_2),
  customers('/customers', Icons.group_outlined, Icons.group),
  comments('/comments', Icons.forum_outlined, Icons.forum),
  offers('/offers', Icons.campaign_outlined, Icons.campaign),
  broadcasts('/messages', Icons.send_outlined, Icons.send),
  reports('/reports', Icons.insert_chart_outlined, Icons.insert_chart),
  settings('/settings', Icons.settings_outlined, Icons.settings);

  const AdminSection(this.path, this.icon, this.selectedIcon);

  final String path;
  final IconData icon;
  final IconData selectedIcon;

  /// Null for the pages everyone in the panel needs.
  StaffArea? get area => switch (this) {
    dashboard || settings => null,
    bookings => StaffArea.bookings,
    orders => StaffArea.orders,
    services || products || inventory => StaffArea.catalog,
    customers => StaffArea.customers,
    comments => StaffArea.comments,
    offers || broadcasts => StaffArea.offers,
    reports => StaffArea.reports,
  };

  bool isOpenTo(StaffRights rights) => switch (area) {
    null => true,
    final area => rights.can(area),
  };

  String label(BuildContext context) {
    final l10n = AdminL10n.of(context);
    return switch (this) {
      dashboard => l10n.dashboard,
      bookings => l10n.bookings,
      orders => l10n.orders,
      services => l10n.services,
      products => l10n.products,
      inventory => l10n.inventory,
      customers => l10n.customers,
      comments => l10n.comments,
      offers => l10n.offers,
      broadcasts => l10n.broadcasts,
      reports => l10n.reports,
      settings => SharedL10n.of(context).settings,
    };
  }
}
