import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../sound/sounds.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => PageFrame(
    title: SharedL10n.of(context).settings,
    maxWidth: 640,
    children: const [
      SettingsPanel(),
      SizedBox(height: Spacing.md),
      _SoundSwitch(),
    ],
  );
}

class _SoundSwitch extends ConsumerWidget {
  const _SoundSwitch();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    return Card(
      child: SwitchListTile(
        value: ref.watch(soundsProvider),
        onChanged: (on) async {
          final messenger = ScaffoldMessenger.of(context);
          final failed = SharedL10n.of(context).settingNotSaved;
          final result = await ref.read(soundsProvider.notifier).turn(on: on);
          if (result is Failed<void>) {
            messenger.showSnackBar(SnackBar(content: Text(failed)));
          }
        },
        secondary: const Icon(Icons.volume_up_outlined),
        title: Text(l10n.sounds),
        subtitle: Text(l10n.soundsHint),
      ),
    );
  }
}
