import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../l10n/admin_l10n.dart';
import '../routes.dart';
import '../state.dart';
import 'admin_section.dart';

class AdminShell extends ConsumerWidget {
  const AdminShell({required this.shell, super.key});

  final StatefulNavigationShell shell;

  /// Says what just happened, on whatever page the panel is open.
  void _announce(
    BuildContext context,
    AsyncValue<List<AppNotification>>? before,
    AsyncValue<List<AppNotification>> now,
  ) {
    // What was there when the panel opened is not news.
    if (before?.value case final known? when now.hasValue && !now.isLoading) {
      final ids = {for (final alert in known) alert.id};
      final alert = now.requireValue
          .where((a) => a.readAt == null && !ids.contains(a.id))
          .firstOrNull;
      if (alert == null) return;
      final route = alertRoute(alert.type, alert.entityId);
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            duration: const Duration(seconds: 8),
            persist: false,
            content: Text(
              '${context.pick(alert.titleAr, alert.titleEn)}\n'
              '${context.pick(alert.bodyAr, alert.bodyEn)}',
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
            action: route == null
                ? null
                : SnackBarAction(
                    label: AdminL10n.of(context).open,
                    onPressed: () => context.go(route),
                  ),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(
      alertsProvider,
      (before, now) => _announce(context, before, now),
    );
    final rights = ref.watch(rightsProvider);
    final open = [
      for (final section in AdminSection.values)
        if (rights.value case final rights?)
          if (section.isOpenTo(rights)) section,
    ];
    final here = AdminSection.values[shell.currentIndex];
    final today = baghdadToday();
    final waiting = ref
        .watch(dashboardProvider((from: today, to: today)))
        .value;
    return AdaptiveShell(
      brandName: AdminL10n.of(context).appTitle,
      compactNavigation: CompactNavigation.drawer,
      selectedIndex: open.indexOf(here),
      // Always the section's first page: what was open below it may have been
      // reached from elsewhere.
      onSelected: (index) {
        context.markTabChosen();
        shell.goBranch(open[index].index, initialLocation: true);
      },
      destinations: [
        for (final section in open)
          ShellDestination(
            label: section.label(context),
            icon: section.icon,
            selectedIcon: section.selectedIcon,
            waiting: switch (section) {
              AdminSection.bookings => waiting?.bookingsWaiting ?? 0,
              AdminSection.orders => waiting?.ordersWaiting ?? 0,
              _ => 0,
            },
          ),
      ],
      child: open.contains(here) ? shell : _Closed(rights),
    );
  }
}

/// Instead of a section this person was not let into.
class _Closed extends ConsumerWidget {
  const _Closed(this.rights);

  final AsyncValue<Object> rights;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: l10n.appTitle,
      children: [
        AsyncView(
          value: rights,
          onRetry: () => ref.invalidate(rightsProvider),
          builder: (_) => EmptyState(
            icon: Icons.lock_outline,
            title: l10n.closedTitle,
            message: l10n.closedMessage,
            action: FilledButton(
              onPressed: () => context.go(Routes.dashboard),
              child: Text(l10n.dashboard),
            ),
          ),
        ),
      ],
    );
  }
}
