import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../push/push_controller.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  Future<void> _markRead(WidgetRef ref) async {
    final profile = await ref.read(profileProvider.future);
    if (profile == null) return;
    await ref
        .read(customerRepositoryProvider)
        .markNotificationsRead(profile.id);
    ref.invalidate(notificationsProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    return PageFrame(
      title: l10n.notifications,
      maxWidth: 640,
      onRefresh: () => ref.refresh(notificationsProvider.future),
      children: [
        AccountOnly(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const PushCard(always: true),
              AsyncView(
                value: ref.watch(notificationsProvider),
                onRetry: () => ref.invalidate(notificationsProvider),
                builder: (items) => items.isEmpty
                    ? EmptyState(
                        icon: Icons.notifications_none,
                        title: l10n.notificationsEmptyTitle,
                        message: l10n.notificationsEmptyMessage,
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        spacing: Spacing.sm,
                        children: [
                          if (items.any((n) => n.readAt == null))
                            Align(
                              alignment: AlignmentDirectional.centerEnd,
                              child: ActionButton(
                                label: l10n.markRead,
                                style: ActionStyle.text,
                                onPressed: () => _markRead(ref),
                              ),
                            ),
                          for (final item in items) _Tile(item),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.item);

  final AppNotification item;

  @override
  Widget build(BuildContext context) {
    final target = notificationRoute(item.type, item.entityId);
    return Card(
      child: ListTile(
        leading: Badge(
          isLabelVisible: item.readAt == null,
          child: Icon(switch (item.type) {
            NotificationType.booking => Icons.event_outlined,
            NotificationType.order => Icons.receipt_long_outlined,
            NotificationType.loyalty => Icons.redeem_outlined,
            NotificationType.offer => Icons.campaign_outlined,
            NotificationType.reminder => Icons.oil_barrel_outlined,
            NotificationType.product => Icons.favorite_border,
            NotificationType.test ||
            NotificationType.other => Icons.notifications_outlined,
          }),
        ),
        title: Text(context.pick(item.titleAr, item.titleEn)),
        subtitle: Text(
          '${context.pick(item.bodyAr, item.bodyEn)}\n'
          '${context.formatDateTime(item.createdAt)}',
        ),
        onTap: target == null ? null : () => context.go(target),
      ),
    );
  }
}
