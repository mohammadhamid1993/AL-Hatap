import 'dart:async';

import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';

class AlertsBell extends ConsumerWidget {
  const AlertsBell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unread = (ref.watch(alertsProvider).value ?? const [])
        .where((alert) => alert.readAt == null)
        .length;
    return IconButton(
      onPressed: () => context.go(Routes.alerts),
      tooltip: AdminL10n.of(context).alertsUnread(unread),
      icon: Badge.count(
        count: unread,
        isLabelVisible: unread > 0,
        child: const Icon(Icons.notifications_outlined),
      ),
    );
  }
}

/// Opening the page reads everything on it, so the number on the bell goes.
class AlertsScreen extends ConsumerStatefulWidget {
  const AlertsScreen({super.key});

  @override
  ConsumerState<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends ConsumerState<AlertsScreen> {
  /// Still marked as new for as long as the page is open.
  final _new = <String>{};
  bool _marking = false;
  bool _isOpen = false;

  /// The page stays alive behind other sections, where nobody sees it.
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isOpen = TickerMode.valuesOf(context).enabled;
    if (isOpen == _isOpen) return;
    _isOpen = isOpen;
    if (!isOpen) return _new.clear();
    final alerts = ref.read(alertsProvider).value;
    // Not while the page is being built.
    if (alerts != null) scheduleMicrotask(() => _read(alerts));
  }

  Future<void> _read(List<AppNotification> alerts) async {
    final unread = {
      for (final alert in alerts)
        if (alert.readAt == null) alert.id,
    };
    final id = ref.read(rightsProvider).value?.profileId;
    if (unread.isEmpty || _marking || id == null || !mounted) return;
    setState(() => _new.addAll(unread));
    _marking = true;
    try {
      await ref.read(adminAuthRepositoryProvider).markAlertsRead(id);
      if (mounted) ref.invalidate(alertsProvider);
    } on AppFailure {
      // Out of reach: they stay unread until the page is opened again.
    } finally {
      _marking = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(alertsProvider, (_, alerts) {
      if (alerts case AsyncData(:final value) when _isOpen) {
        unawaited(_read(value));
      }
    });
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: l10n.alerts,
      maxWidth: 720,
      onRefresh: () => ref.refresh(alertsProvider.future),
      children: [
        AsyncView(
          value: ref.watch(alertsProvider),
          onRetry: () => ref.invalidate(alertsProvider),
          builder: (alerts) => alerts.isEmpty
              ? EmptyState(
                  icon: Icons.notifications_none,
                  title: l10n.noAlerts,
                  message: l10n.noAlertsMessage,
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Spacing.sm,
                  children: [
                    for (final alert in alerts)
                      _Alert(alert, isNew: _new.contains(alert.id)),
                  ],
                ),
        ),
        const SizedBox(height: Spacing.lg),
        Text(l10n.alertsOnPhone, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _Alert extends StatelessWidget {
  const _Alert(this.alert, {required this.isNew});

  final AppNotification alert;
  final bool isNew;

  @override
  Widget build(BuildContext context) {
    final target = alertRoute(alert.type, alert.entityId);
    return Card(
      child: ListTile(
        leading: Badge(
          isLabelVisible: isNew || alert.readAt == null,
          child: Icon(switch (alert.type) {
            NotificationType.staffBooking => Icons.event_outlined,
            NotificationType.staffOrder => Icons.receipt_long_outlined,
            NotificationType.staffComment => Icons.forum_outlined,
            NotificationType.staffReview => Icons.star_outline,
            NotificationType.staffRequest => Icons.lock_reset,
            NotificationType.staffSecurity => Icons.shield_outlined,
            _ => Icons.notifications_outlined,
          }),
        ),
        title: Text(context.pick(alert.titleAr, alert.titleEn)),
        subtitle: Text(
          '${context.pick(alert.bodyAr, alert.bodyEn)}\n'
          '${context.formatDateTime(alert.createdAt)}',
        ),
        onTap: target == null ? null : () => context.go(target),
      ),
    );
  }
}
