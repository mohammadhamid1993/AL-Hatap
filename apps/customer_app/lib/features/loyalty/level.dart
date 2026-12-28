import 'package:design_system/design_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../state.dart';

Color _color(LevelId id) => switch (id) {
  LevelId.silver => BrandColors.silver,
  LevelId.gold => BrandColors.gold,
  LevelId.diamond => const Color(0xFF8FD3F4),
};

/// The customer's level, once they have one.
class LevelBadge extends ConsumerWidget {
  const LevelBadge({required this.visits, super.key});

  final int visits;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final level = levelAt(
      ref.watch(levelsProvider).value ?? const [],
      visits,
    ).now;
    if (level == null) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.only(top: Spacing.xs),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: ShapeDecoration(
        color: _color(level.id),
        shape: const SlantedBorder(),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: Spacing.xs,
        children: [
          const Icon(
            Icons.workspace_premium,
            size: 18,
            color: BrandColors.black,
          ),
          Flexible(
            child: Text(
              CustomerL10n.of(context).level(level.id.name),
              style: Theme.of(context).textTheme.labelMedium
                  ?.copyWith(color: BrandColors.black),
            ),
          ),
        ],
      ),
    );
  }
}

/// How far the next level is, and what each gives.
class LevelCard extends ConsumerWidget {
  const LevelCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final levels = ref.watch(levelsProvider).value ?? const [];
    final visits = ref.watch(profileProvider).value?.visits;
    if (levels.isEmpty || visits == null) return const SizedBox.shrink();
    final l10n = CustomerL10n.of(context);
    final (:now, :next) = levelAt(levels, visits);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l10n.levelTitle),
        PaddedCard(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final level in levels)
                  Expanded(
                    child: _Step(
                      level,
                      reached: visits >= level.minVisits,
                      here: level.id == now?.id,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: Spacing.sm),
            Text(
              next == null
                  ? l10n.visitsCount(visits)
                  : l10n.levelNext(
                      next.minVisits - visits,
                      l10n.level(next.id.name),
                    ),
              textAlign: TextAlign.center,
            ),
            for (final level in levels)
              if (level.perksAr case final perks? when perks.isNotEmpty)
                InfoRow(
                  label: l10n.level(level.id.name),
                  value: context.pick(perks, level.perksEn),
                ),
          ],
        ),
      ],
    );
  }
}

/// One level, with the visits it takes.
class _Step extends StatelessWidget {
  const _Step(this.level, {required this.reached, required this.here});

  final CustomerLevel level;
  final bool reached;
  final bool here;

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Column(
      children: [
        MediaQuery.withClampedTextScaling(
          maxScaleFactor: 1.3,
          child: Hexagon(
            size: 60,
            color: reached ? _color(level.id) : colors.surfaceContainerHighest,
            child: Text(
              '${level.minVisits}',
              semanticsLabel: l10n.visitsCount(level.minVisits),
              style: theme.textTheme.titleLarge?.copyWith(
                color: reached ? BrandColors.black : colors.onSurfaceVariant,
              ),
            ),
          ),
        ),
        const SizedBox(height: Spacing.xs),
        Text(
          l10n.level(level.id.name),
          textAlign: TextAlign.center,
          style: theme.textTheme.titleSmall,
        ),
        if (reached)
          Text(
            here ? l10n.levelHere : l10n.levelReached,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
      ],
    );
  }
}

/// Coupons only this customer can use.
class MyCoupons extends ConsumerWidget {
  const MyCoupons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final coupons = ref.watch(couponsProvider).value ?? const [];
    if (coupons.isEmpty) return const SizedBox.shrink();
    final l10n = CustomerL10n.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l10n.myCoupons),
        Card(
          child: Column(
            children: [
              for (final coupon in coupons)
                ListTile(
                  leading: const Icon(Icons.local_offer_outlined),
                  title: Text(
                    [
                      coupon.code,
                      if (coupon.amount case final amount?)
                        context.money(amount),
                      if (coupon.percent case final percent?)
                        l10n.discount(percent),
                    ].join(' · '),
                  ),
                  subtitle: coupon.endsAt == null
                      ? null
                      : Text(
                          l10n.couponUntil(context.formatDate(coupon.endsAt!)),
                        ),
                  trailing: CopyButton(coupon.code),
                ),
            ],
          ),
        ),
        const SizedBox(height: Spacing.sm),
        Text(l10n.couponUse, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class CopyButton extends StatelessWidget {
  const CopyButton(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => IconButton(
    onPressed: () => runAction(
      context,
      () => Clipboard.setData(ClipboardData(text: text)),
      success: CustomerL10n.of(context).copied,
    ),
    tooltip: CustomerL10n.of(context).copy,
    icon: const Icon(Icons.copy),
  );
}

/// The customer's code for friends. Hidden while the centre gives nothing.
class InviteFriend extends ConsumerWidget {
  const InviteFriend({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final amount = ref.watch(centreProvider).value?.referralAmount;
    final code = ref.watch(profileProvider).value?.referralCode;
    if (amount == null || code == null) return const SizedBox.shrink();
    final l10n = CustomerL10n.of(context);
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l10n.friendTitle),
        PaddedCard(
          children: [
            Text(l10n.friendMessage(context.money(amount))),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: SelectableText(
                    code,
                    textDirection: TextDirection.ltr,
                    style: text.titleLarge,
                  ),
                ),
                CopyButton(code),
              ],
            ),
            ActionButton(
              label: l10n.friendShare,
              icon: Icons.share_outlined,
              onPressed: () => ref
                  .read(deviceServicesProvider)
                  .share(
                    l10n.friendText(context.money(amount), friendLink(code)),
                  ),
            ),
          ],
        ),
      ],
    );
  }
}
