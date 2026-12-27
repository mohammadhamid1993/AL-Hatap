import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import 'features/dashboard/dashboard_screen.dart';
import 'features/pending_section_screen.dart';
import 'features/settings/settings_screen.dart';
import 'shell/admin_section.dart';
import 'shell/admin_shell.dart';

GoRouter createRouter({String? initialLocation}) => GoRouter(
  initialLocation: initialLocation,
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (_, _, shell) => AdminShell(shell: shell),
      branches: [
        for (final section in AdminSection.values)
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: section.path,
                builder: (_, _) => switch (section) {
                  AdminSection.dashboard => const DashboardScreen(),
                  AdminSection.settings => const SettingsScreen(),
                  _ => PendingSectionScreen(section: section),
                },
              ),
            ],
          ),
      ],
    ),
  ],
  errorBuilder: (_, _) => const NotFoundScreen(),
);
