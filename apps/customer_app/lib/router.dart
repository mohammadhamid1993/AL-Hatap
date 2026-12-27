import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import 'features/account/account_screen.dart';
import 'features/account/settings_screen.dart';
import 'features/bookings/bookings_screen.dart';
import 'features/home/home_screen.dart';
import 'features/services/services_screen.dart';
import 'features/store/store_screen.dart';
import 'routes.dart';
import 'shell/customer_shell.dart';

/// Branches are listed in the same order as the destinations in
/// [CustomerShell].
GoRouter createRouter({String? initialLocation}) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, _, shell) => CustomerShell(shell: shell),
      branches: [
        _branch(Routes.home, const HomeScreen()),
        _branch(Routes.services, const ServicesScreen()),
        _branch(Routes.store, const StoreScreen()),
        _branch(Routes.bookings, const BookingsScreen()),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: Routes.account,
              builder: (_, _) => const AccountScreen(),
              routes: [
                GoRoute(
                  path: Routes.settingsSegment,
                  builder: (_, _) => const SettingsScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
  errorBuilder: (_, _) => const NotFoundScreen(),
);

StatefulShellBranch _branch(String path, Widget screen) => StatefulShellBranch(
  routes: [GoRoute(path: path, builder: (_, _) => screen)],
);
