import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class SentNotificationsScreen extends ConsumerWidget {
  const SentNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: l10n.sentNotifications,
      maxWidth: 720,
      onRefresh: () => ref.refresh(sentNotificationsProvider.future),
      actions: [
        FilledButton.icon(
          onPressed: () => context.go(Routes.newBroadcast()),
          icon: const Icon(Icons.send_outlined),
          label: Text(l10n.sendMessage),
        ),
      ],
      children: [
        AsyncView(
          value: ref.watch(sentNotificationsProvider),
          onRetry: () => ref.invalidate(sentNotificationsProvider),
          builder: (page) => page.items.isEmpty
              ? Text(l10n.noNotifications)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Spacing.sm,
                  children: [
                    for (final item in page.items) _Sent(item),
                    MoreButton(
                      page: page,
                      onMore: () => ref
                          .read(sentNotificationsProvider.notifier)
                          .loadMore(),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class _Sent extends ConsumerWidget {
  const _Sent(this.item);

  final SentNotification item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final colors = StatusColors.of(context);
    final last = item.attempts.firstOrNull;
    return PaddedCard(
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: Spacing.sm,
          runSpacing: Spacing.xs,
          children: [
            Text(
              item.customer?.fullName ?? l10n.deletedCustomer,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (last != null)
              StatusChip(
                label: l10n.pushState(last.status.name),
                color: switch (last.status) {
                  PushState.queued => colors.warning,
                  PushState.accepted => colors.info,
                  PushState.delivered => colors.success,
                  PushState.failed => Theme.of(context).colorScheme.error,
                },
              ),
          ],
        ),
        Text(context.pick(item.bodyAr, item.bodyEn)),
        Text(
          context.formatDateTime(item.createdAt),
          style: Theme.of(context).textTheme.bodySmall,
        ),
        if (last?.errorCode case final code?) Text(l10n.pushError(code)),
        if (last?.status != PushState.queued)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: ActionButton(
              label: l10n.resend,
              style: ActionStyle.text,
              onPressed: () async {
                await ref
                    .read(operationsRepositoryProvider)
                    .resendNotification(item.id);
                ref.invalidate(sentNotificationsProvider);
              },
            ),
          ),
      ],
    );
  }
}
