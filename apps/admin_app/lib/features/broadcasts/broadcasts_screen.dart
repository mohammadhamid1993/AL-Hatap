import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';

/// What the centre wrote to its customers, and the way to write more.
class BroadcastsScreen extends ConsumerWidget {
  const BroadcastsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: l10n.broadcasts,
      maxWidth: 720,
      onRefresh: () => ref.refresh(broadcastsProvider.future),
      actions: [
        FilledButton.icon(
          onPressed: () => context.go(Routes.newBroadcast()),
          icon: const Icon(Icons.send_outlined),
          label: Text(l10n.sendMessage),
        ),
      ],
      children: [
        AsyncView(
          value: ref.watch(broadcastsProvider),
          onRetry: () => ref.invalidate(broadcastsProvider),
          builder: (sent) => sent.isEmpty
              ? EmptyState(
                  icon: Icons.send_outlined,
                  title: l10n.noBroadcasts,
                  message: l10n.noBroadcastsMessage,
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Spacing.sm,
                  children: [for (final item in sent) _Sent(item)],
                ),
        ),
      ],
    );
  }
}

IconData broadcastIcon(BroadcastKind kind) => switch (kind) {
  BroadcastKind.greeting => Icons.waving_hand_outlined,
  BroadcastKind.offer => Icons.campaign_outlined,
  BroadcastKind.product => Icons.sell_outlined,
  BroadcastKind.service => Icons.car_repair_outlined,
};

class _Sent extends ConsumerWidget {
  const _Sent(this.item);

  final Broadcast item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final small = Theme.of(context).textTheme.bodySmall;
    final audience = item.audience;
    final make = ref
        .watch(vehicleMakesProvider)
        .value
        ?.where((make) => make.id == audience.makeId)
        .firstOrNull;
    return PaddedCard(
      children: [
        Row(
          spacing: Spacing.sm,
          children: [
            Icon(
              broadcastIcon(item.kind),
              semanticLabel: l10n.broadcastKind(item.kind.name),
            ),
            Expanded(
              child: Text(
                item.title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ),
          ],
        ),
        Text(item.body),
        const SizedBox(height: Spacing.xs),
        Text(
          '${switch (audience.to) {
            AudienceGroup.make when make != null => l10n.audienceMake(context.pick(make.nameAr, make.nameEn)),
            AudienceGroup.level => l10n.audienceLevel(l10n.levelName(audience.level!.name)),
            AudienceGroup.away => l10n.audienceAway(audience.days!),
            AudienceGroup.people => l10n.audiencePeople(item.recipients),
            _ => l10n.audienceGroup(audience.to.name),
          }} · ${l10n.readBy(item.readCount, item.recipients)}',
          style: small,
        ),
        Text(context.formatDateTime(item.createdAt), style: small),
      ],
    );
  }
}
