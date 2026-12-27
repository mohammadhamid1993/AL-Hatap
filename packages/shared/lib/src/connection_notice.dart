import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/shared_l10n.dart';

/// Shown instead of the app when this build cannot reach a server.
class NotConfiguredScreen extends StatelessWidget {
  const NotConfiguredScreen({required this.status, super.key});

  final ConfigStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = SharedL10n.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Spacing.md),
            child: EmptyState(
              icon: Icons.cloud_off_outlined,
              title: l10n.notConnectedTitle,
              message: switch (status) {
                ConfigInvalid(:final keys) => l10n.connectionInvalid(
                  keys.join(' · '),
                ),
                _ => l10n.connectionMissing,
              },
            ),
          ),
        ),
      ),
    );
  }
}
