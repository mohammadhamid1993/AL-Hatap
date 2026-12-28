import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';
import 'package:validators/validators.dart';

import '../../install/install_prompt.dart';
import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../version.dart';
import '../../widgets/common.dart';
import '../loyalty/level.dart';

class AccountScreen extends ConsumerWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final shared = SharedL10n.of(context);
    final signedIn = ref.watch(userIdProvider) != null;
    final profile = ref.watch(profileProvider).value;

    Widget links(List<(IconData, String, String)> items) => Card(
      child: Column(
        children: [
          for (final (icon, label, route) in items)
            ListTile(
              leading: DecoratedBox(
                decoration: BoxDecoration(
                  color: BrandColors.amber.withValues(alpha: 0.18),
                  borderRadius: Radii.control,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(Spacing.sm),
                  child: Icon(
                    icon,
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
              title: Text(label),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.go(route),
            ),
        ],
      ),
    );

    return PageFrame(
      title: l10n.account,
      maxWidth: 640,
      children: [
        AccountOnly(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Spacing.md,
            children: [
              if (profile != null)
                PaddedCard(
                  onTap: () => context.go(Routes.profile),
                  children: [
                    Row(
                      spacing: Spacing.md,
                      children: [
                        Avatar(
                          name: profile.fullName,
                          path: profile.avatarPath,
                          radius: 30,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                profile.fullName ?? '',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Text(
                                localIraqiPhone(profile.phone ?? ''),
                                textDirection: TextDirection.ltr,
                              ),
                              LevelBadge(visits: profile.visits),
                            ],
                          ),
                        ),
                        const Icon(Icons.edit_outlined),
                      ],
                    ),
                  ],
                ),
              links([
                (Icons.directions_car_outlined, l10n.vehicles, Routes.vehicles),
                (Icons.receipt_long_outlined, l10n.orders, Routes.orders),
                (Icons.event_outlined, l10n.bookings, Routes.bookings),
                (Icons.favorite_border, l10n.favorites, Routes.favorites),
                (Icons.redeem_outlined, l10n.loyalty, Routes.loyalty),
                (
                  Icons.notifications_outlined,
                  l10n.notifications,
                  Routes.notifications,
                ),
              ]),
            ],
          ),
        ),
        const SizedBox(height: Spacing.md),
        const InstallCard(),
        links([
          (Icons.info_outline, l10n.about, Routes.about),
          (Icons.tune, shared.settings, Routes.settings),
          (Icons.privacy_tip_outlined, l10n.privacy, Routes.privacy),
        ]),
        const SizedBox(height: Spacing.md),
        const WhatsAppButton(),
        if (signedIn) ...[
          const SizedBox(height: Spacing.md),
          ActionButton(
            label: shared.signOut,
            icon: Icons.logout,
            style: ActionStyle.outlined,
            onPressed: () => ref.read(authRepositoryProvider).signOut(),
          ),
        ],
        const SizedBox(height: Spacing.md),
        Text(
          l10n.version(appVersion),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall
              ?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
        ),
      ],
    );
  }
}
