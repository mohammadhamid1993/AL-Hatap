import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../version.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final mine = ref.watch(rightsProvider).value;
    final settings = mine?.can(StaffArea.settings) ?? false;
    final owner = mine?.isOwner ?? false;
    return PageFrame(
      title: SharedL10n.of(context).settings,
      maxWidth: 640,
      children: [
        Card(
          child: Column(
            children: [
              for (final (allowed, icon, label, route) in [
                (
                  settings,
                  Icons.store_outlined,
                  l10n.centre,
                  Routes.centreSettings,
                ),
                (
                  settings,
                  Icons.event_outlined,
                  l10n.bookingSettings,
                  Routes.bookingSettings,
                ),
                (
                  settings,
                  Icons.local_shipping_outlined,
                  l10n.delivery,
                  Routes.deliverySettings,
                ),
                (
                  settings,
                  Icons.directions_car_outlined,
                  l10n.vehicleNames,
                  Routes.vehicleSettings,
                ),
                (
                  settings,
                  Icons.workspace_premium_outlined,
                  l10n.levels,
                  Routes.levels,
                ),
                (
                  mine?.can(StaffArea.offers) ?? false,
                  Icons.notifications_outlined,
                  l10n.sentNotifications,
                  Routes.sentNotifications,
                ),
                (owner, Icons.badge_outlined, l10n.staff, Routes.staff),
                (owner, Icons.history, l10n.auditLog, Routes.auditLog),
                (true, Icons.shield_outlined, l10n.security, Routes.security),
              ])
                if (allowed)
                  ListTile(
                    leading: Icon(icon),
                    title: Text(label),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.go(route),
                  ),
            ],
          ),
        ),
        const SizedBox(height: Spacing.md),
        const SettingsPanel(),
        const SizedBox(height: Spacing.md),
        ActionButton(
          label: SharedL10n.of(context).signOut,
          icon: Icons.logout,
          style: ActionStyle.outlined,
          onPressed: () => ref.read(authRepositoryProvider).signOut(),
        ),
        const SizedBox(height: Spacing.lg),
        Text(
          l10n.version(appVersion),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
