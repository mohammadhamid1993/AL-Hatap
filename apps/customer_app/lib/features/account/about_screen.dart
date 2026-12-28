import 'package:design_system/design_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../state.dart';
import '../../version.dart';
import '../../widgets/common.dart';

/// The photographers, in the order of `images/credits.txt`. Their licence asks
/// for this line for as long as the starting pictures are used.
final _photographersProvider = FutureProvider<List<String>>((ref) async {
  final text = await rootBundle.loadString('images/credits.txt');
  return {
    for (final line in text.split('\n'))
      if (line.startsWith('by ')) line.substring(3).trim(),
  }.toList();
});

class AboutScreen extends ConsumerWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final theme = Theme.of(context);
    final centre = ref.watch(centreProvider).value;
    final names = ref.watch(_photographersProvider).value ?? const [];
    final small = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return PageFrame(
      title: l10n.about,
      maxWidth: 640,
      children: [
        const Center(child: BrandLogo()),
        const SizedBox(height: Spacing.lg),
        Text(
          centre?.aboutAr == null
              ? l10n.aboutDefault
              : context.pick(centre!.aboutAr!, centre.aboutEn),
          style: theme.textTheme.bodyLarge,
        ),
        const _Hours(),
        const VisitUs(),
        const SizedBox(height: Spacing.xl),
        Text(
          l10n.version(appVersion),
          textAlign: TextAlign.center,
          style: small,
        ),
        if (names.isNotEmpty) ...[
          const SizedBox(height: Spacing.sm),
          Text(
            l10n.photoCredits(names.join('، ')),
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ],
    );
  }
}

class _Hours extends ConsumerWidget {
  const _Hours();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hours = ref.watch(businessHoursProvider).value ?? const [];
    if (hours.isEmpty) return const SizedBox.shrink();
    final l10n = CustomerL10n.of(context);
    String time(String clock) {
      final [hour, minute, ...] = clock.split(':').map(int.parse).toList();
      return context.formatTime(
        fromBaghdadTime(DateTime(2026, 1, 1, hour, minute)),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l10n.workingHours),
        PaddedCard(
          children: [
            // The week starts on Saturday.
            for (final day in const [6, 0, 1, 2, 3, 4, 5])
              InfoRow(
                // The 4th of January 2026 is a Sunday.
                label: context.formatWeekday(DateTime(2026, 1, 4 + day)),
                value: hours.any((h) => h.weekday == day)
                    ? hours
                          .where((h) => h.weekday == day)
                          .map(
                            (h) => '${time(h.opensAt)} – ${time(h.closesAt)}',
                          )
                          .join('\n')
                    : l10n.closed,
              ),
          ],
        ),
      ],
    );
  }
}

/// Where the centre is and how to reach it.
class VisitUs extends ConsumerWidget {
  const VisitUs({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final centre = ref.watch(centreProvider).value;
    if (centre == null) return const SizedBox.shrink();
    final hasPlace = centre.latitude != null && centre.longitude != null;
    if (centre.addressAr == null && !hasPlace && centre.whatsappPhone == null) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(CustomerL10n.of(context).visitUs),
        PaddedCard(
          children: [
            if (centre.addressAr case final address?)
              Text(context.pick(address, centre.addressEn)),
            const SizedBox(height: Spacing.sm),
            const Wrap(
              spacing: Spacing.sm,
              runSpacing: Spacing.sm,
              children: [DirectionsButton(), WhatsAppButton()],
            ),
          ],
        ),
      ],
    );
  }
}
