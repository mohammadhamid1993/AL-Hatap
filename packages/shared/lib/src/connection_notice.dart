import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/shared_l10n.dart';
import 'providers.dart';

/// States how this build is configured. Phase 3 replaces it with the live
/// connection state.
class ConnectionNotice extends ConsumerWidget {
  const ConnectionNotice({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = SharedL10n.of(context);
    final colors = StatusColors.of(context);
    final (icon, color, message) = switch (ref.watch(configStatusProvider)) {
      ConfigMissing() => (
        Icons.cloud_off_outlined,
        colors.warning,
        l10n.connectionMissing,
      ),
      ConfigInvalid(:final keys) => (
        Icons.error_outline,
        Theme.of(context).colorScheme.error,
        l10n.connectionInvalid(keys.join(' · ')),
      ),
      ConfigReady() => (
        Icons.settings_outlined,
        colors.info,
        l10n.connectionInactive,
      ),
    };
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Row(
          spacing: Spacing.md,
          children: [
            Icon(icon, color: color),
            Expanded(child: Text(message)),
          ],
        ),
      ),
    );
  }
}
