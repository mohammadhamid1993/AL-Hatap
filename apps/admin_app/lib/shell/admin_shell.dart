import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../l10n/admin_l10n.dart';
import 'admin_section.dart';

class AdminShell extends StatelessWidget {
  const AdminShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context) => AdaptiveShell(
    brandName: AdminL10n.of(context).appTitle,
    compactNavigation: CompactNavigation.drawer,
    selectedIndex: shell.currentIndex,
    // Choosing the open section again returns to its first page.
    onSelected: (index) =>
        shell.goBranch(index, initialLocation: index == shell.currentIndex),
    destinations: [
      for (final section in AdminSection.values)
        ShellDestination(
          label: section.label(context),
          icon: section.icon,
          selectedIcon: section.selectedIcon,
        ),
    ],
    child: shell,
  );
}
