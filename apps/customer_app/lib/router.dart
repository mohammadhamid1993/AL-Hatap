import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import 'features/account/about_screen.dart';
import 'features/account/account_screen.dart';
import 'features/account/privacy_screen.dart';
import 'features/account/profile_screen.dart';
import 'features/account/settings_screen.dart';
import 'features/auth/auth_screens.dart';
import 'features/auth/invitation_screen.dart';
import 'features/bookings/bookings_screen.dart';
import 'features/bookings/new_booking_screen.dart';
import 'features/bookings/reschedule_screen.dart';
import 'features/home/home_screen.dart';
import 'features/home/search_screen.dart';
import 'features/loyalty/loyalty_screen.dart';
import 'features/notifications/notifications_screen.dart';
import 'features/orders/orders_screen.dart';
import 'features/services/services_screen.dart';
import 'features/store/cart_screen.dart';
import 'features/store/checkout_screen.dart';
import 'features/store/favorites_screen.dart';
import 'features/store/product_screen.dart';
import 'features/store/store_screen.dart';
import 'features/vehicles/history_screen.dart';
import 'features/vehicles/vehicles_screen.dart';
import 'routes.dart';
import 'shell/customer_shell.dart';

/// Branches are listed in the same order as the destinations in
/// [CustomerShell]. Paths match the ones [Routes] builds.
GoRouter createRouter({String? initialLocation}) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, _, shell) => CustomerShell(shell: shell),
      branches: [
        _branch(Routes.home, const HomeScreen(), [
          _page('search', (_) => const SearchScreen()),
        ]),
        _branch(Routes.services, const ServicesScreen(), [
          _page('category/:id', (state) => CategoryScreen(id: _id(state))),
          _page('item/:id', (state) => ServiceScreen(id: _id(state))),
        ]),
        _branch(Routes.store, const StoreScreen(), [
          _page('product/:id', (state) => ProductScreen(id: _id(state))),
          _page('cart', (_) => const CartScreen(), [
            _page('checkout', (_) => const CheckoutScreen()),
          ]),
        ]),
        _branch(Routes.bookings, const BookingsScreen(), [
          _page(
            'new',
            (state) => NewBookingScreen(
              // A new page for each starting service: the page's own key
              // leaves out what follows the question mark.
              key: ValueKey(state.uri.toString()),
              serviceIds: [
                ...?state.uri.queryParameters['service']?.split(','),
              ],
              vehicleId: state.uri.queryParameters['car'],
            ),
          ),
          _page('view/:id', (state) => BookingScreen(id: _id(state)), [
            _page('time', (state) => RescheduleScreen(id: _id(state))),
          ]),
        ]),
        _branch(Routes.account, const AccountScreen(), [
          _page('settings', (_) => const SettingsScreen()),
          _page('about', (_) => const AboutScreen()),
          _page('privacy', (_) => const PrivacyScreen()),
          _page('profile', (_) => const ProfileScreen()),
          _page('vehicles', (_) => const VehiclesScreen(), [
            _page('new', (_) => const NewVehicleScreen()),
            _page('view/:id', (state) => VehicleScreen(id: _id(state)), [
              _page('history', (state) => HistoryScreen(id: _id(state))),
            ]),
          ]),
          _page('favorites', (_) => const FavoritesScreen()),
          _page('orders', (_) => const OrdersScreen(), [
            _page('view/:id', (state) => OrderScreen(id: _id(state))),
          ]),
          _page('loyalty', (_) => const LoyaltyScreen()),
          _page('notifications', (_) => const NotificationsScreen()),
          _page(
            'sign-in',
            (state) => SignInScreen(from: state.uri.queryParameters['from']),
          ),
          _page(
            'sign-up',
            (state) => SignUpScreen(
              from: state.uri.queryParameters['from'],
              friendCode: state.uri.queryParameters['friend'],
            ),
          ),
          _page(
            'invite/:code',
            (state) => InvitationScreen(code: state.pathParameters['code']!),
          ),
          _page('reset-password', (_) => const ResetPasswordScreen()),
        ]),
      ],
    ),
  ],
  errorBuilder: (_, _) => const NotFoundScreen(),
);

String _id(GoRouterState state) => state.pathParameters['id']!;

StatefulShellBranch _branch(
  String path,
  Widget screen, [
  List<RouteBase> children = const [],
]) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (_, _) => screen, routes: children)],
);

GoRoute _page(
  String path,
  Widget Function(GoRouterState state) build, [
  List<RouteBase> children = const [],
]) =>
    GoRoute(path: path, builder: (_, state) => build(state), routes: children);
