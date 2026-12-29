import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import 'features/access/access_gate.dart';
import 'features/access/security_screen.dart';
import 'features/bookings/booking_screen.dart';
import 'features/bookings/bookings_screen.dart';
import 'features/broadcasts/broadcast_editor.dart';
import 'features/broadcasts/broadcasts_screen.dart';
import 'features/comments/comments_screen.dart';
import 'features/comments/reviews_screen.dart';
import 'features/customers/customer_screen.dart';
import 'features/customers/customers_screen.dart';
import 'features/customers/new_customer_screen.dart';
import 'features/dashboard/alerts_screen.dart';
import 'features/dashboard/dashboard_screen.dart';
import 'features/inventory/inventory_screen.dart';
import 'features/offers/coupons_screen.dart';
import 'features/offers/offers_screen.dart';
import 'features/orders/invoice_screen.dart';
import 'features/orders/orders_screen.dart';
import 'features/products/product_editor.dart';
import 'features/products/products_screen.dart';
import 'features/reports/reports_screen.dart';
import 'features/services/services_screen.dart';
import 'features/settings/audit_log_screen.dart';
import 'features/settings/booking_settings_screen.dart';
import 'features/settings/centre_settings_screen.dart';
import 'features/settings/levels_screen.dart';
import 'features/settings/lists_settings.dart';
import 'features/settings/sent_notifications_screen.dart';
import 'features/settings/settings_screen.dart';
import 'features/settings/staff_screen.dart';
import 'routes.dart';
import 'shell/admin_section.dart';
import 'shell/admin_shell.dart';

/// Paths match the ones [Routes] builds.
GoRouter createRouter({String? initialLocation}) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, _, shell) => AccessGate(child: AdminShell(shell: shell)),
      branches: [
        for (final section in AdminSection.values)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: section.path,
                builder: (_, _) => _root(section),
                routes: _pages(section),
              ),
            ],
          ),
      ],
    ),
  ],
  errorBuilder: (_, _) => const NotFoundScreen(),
);

Widget _root(AdminSection section) => switch (section) {
  AdminSection.dashboard => const DashboardScreen(),
  AdminSection.bookings => const BookingsScreen(),
  AdminSection.orders => const OrdersScreen(),
  AdminSection.services => const ServicesScreen(),
  AdminSection.products => const ProductsScreen(),
  AdminSection.inventory => const InventoryScreen(),
  AdminSection.customers => const CustomersScreen(),
  AdminSection.comments => const CommentsScreen(),
  AdminSection.offers => const OffersScreen(),
  AdminSection.broadcasts => const BroadcastsScreen(),
  AdminSection.reports => const ReportsScreen(),
  AdminSection.settings => const SettingsScreen(),
};

List<GoRoute> _pages(AdminSection section) => switch (section) {
  AdminSection.reports => const [],
  // Its own path is the root already.
  AdminSection.dashboard => [_page('alerts', const AlertsScreen())],
  AdminSection.bookings => [_item((id) => BookingScreen(id: id))],
  AdminSection.orders => [
    _item((id) => OrderScreen(id: id), [
      GoRoute(
        path: 'invoice',
        builder: (_, state) => InvoiceScreen(id: state.pathParameters['id']!),
      ),
    ]),
  ],
  AdminSection.services => [
    _page('new', const ServiceEditor()),
    _item((id) => ServiceEditor(key: ValueKey(id), id: id)),
  ],
  AdminSection.products => [
    _page('new', const ProductEditor()),
    _page('categories', const ProductCategoriesScreen()),
    _item((id) => ProductEditor(key: ValueKey(id), id: id)),
  ],
  AdminSection.inventory => [_item((id) => StockScreen(productId: id))],
  AdminSection.customers => [
    _page('new', const NewCustomerScreen()),
    _page('password-requests', const PasswordRequestsScreen()),
    _item((id) => CustomerScreen(id: id)),
  ],
  AdminSection.comments => [_page('reviews', const ReviewsScreen())],
  AdminSection.offers => [
    _page('new', const OfferEditor()),
    _page('coupons', const CouponsScreen(), [
      _page('new', const CouponEditor()),
      _item((id) => CouponEditor(key: ValueKey(id), id: id)),
    ]),
    _item((id) => OfferEditor(key: ValueKey(id), id: id)),
  ],
  AdminSection.broadcasts => [
    GoRoute(
      path: 'new',
      builder: (_, state) {
        final begun = state.uri.queryParameters;
        return BroadcastEditor(
          // What was written to one person is not for the next.
          key: ValueKey(state.uri.toString()),
          customerId: begun['to'],
          offerId: begun['offer'],
          productId: begun['product'],
          serviceId: begun['service'],
        );
      },
    ),
  ],
  AdminSection.settings => [
    _page('centre', const CentreSettingsScreen()),
    _page('booking', const BookingSettingsScreen()),
    _page('delivery', const DeliverySettingsScreen()),
    _page('vehicles', const VehicleNamesScreen()),
    _page('notifications', const SentNotificationsScreen()),
    _page('levels', const LevelsScreen()),
    _page('staff', const StaffScreen()),
    _page('security', const SecurityScreen()),
    _page('log', const AuditLogScreen()),
  ],
};

GoRoute _page(
  String path,
  Widget screen, [
  List<RouteBase> children = const [],
]) => GoRoute(path: path, builder: (_, _) => screen, routes: children);

GoRoute _item(
  Widget Function(String id) build, [
  List<RouteBase> children = const [],
]) => GoRoute(
  path: 'view/:id',
  builder: (_, state) => build(state.pathParameters['id']!),
  routes: children,
);
