import 'package:design_system/design_system.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/customer_l10n.dart';

class CustomerShell extends StatelessWidget {
  const CustomerShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return AdaptiveShell(
      brandName: l10n.appTitle,
      compactNavigation: CompactNavigation.bottomBar,
      selectedIndex: shell.currentIndex,
      // Choosing the open tab again returns to its first page.
      onSelected: (index) =>
          shell.goBranch(index, initialLocation: index == shell.currentIndex),
      destinations: [
        ShellDestination(
          label: l10n.home,
          icon: Icons.home_outlined,
          selectedIcon: Icons.home,
        ),
        ShellDestination(
          label: l10n.services,
          icon: Icons.car_repair_outlined,
          selectedIcon: Icons.car_repair,
        ),
        ShellDestination(
          label: l10n.store,
          icon: Icons.storefront_outlined,
          selectedIcon: Icons.storefront,
        ),
        ShellDestination(
          label: l10n.bookings,
          icon: Icons.event_outlined,
          selectedIcon: Icons.event,
        ),
        ShellDestination(
          label: l10n.account,
          icon: Icons.person_outline,
          selectedIcon: Icons.person,
        ),
      ],
      child: shell,
    );
  }
}
