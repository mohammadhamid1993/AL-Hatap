import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import '../l10n/customer_l10n.dart';
import '../push/push_invitation.dart';
import '../routes.dart';

/// Takes the home page back to its start.
final homeTopProvider = Provider<ReturnToTop>((ref) {
  final signal = ReturnToTop();
  ref.onDispose(signal.dispose);
  return signal;
});

class CustomerShell extends ConsumerWidget {
  const CustomerShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    return AdaptiveShell(
      brandName: l10n.appTitle,
      compactNavigation: CompactNavigation.bottomBar,
      selectedIndex: shell.currentIndex,
      // Always the tab's first page: what was open below it may have been
      // reached from elsewhere.
      onSelected: (index) {
        context.markTabChosen();
        shell.goBranch(index, initialLocation: true);
        if (index == 0) ref.read(homeTopProvider)();
      },
      action: ShellAction(
        label: l10n.book,
        icon: Icons.event_available,
        onPressed: () => context.go(Routes.newBooking()),
      ),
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
          // Phones have the action instead, and a link in the account.
          onBar: false,
        ),
        ShellDestination(
          label: l10n.account,
          icon: Icons.person_outline,
          selectedIcon: Icons.person,
        ),
      ],
      child: PushInvitation(child: shell),
    );
  }
}
