import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';

import '../l10n/shared_l10n.dart';
import 'settings_controllers.dart';

/// Device settings both apps offer.
class SettingsPanel extends ConsumerWidget {
  const SettingsPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = SharedL10n.of(context);
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Choice(
            label: l10n.language,
            selected: ref.watch(languageControllerProvider),
            // Each language is written in itself, so anyone can find theirs.
            options: const {
              AppLanguage.arabic: 'العربية',
              AppLanguage.english: 'English',
            },
            onSelected: ref.read(languageControllerProvider.notifier).select,
          ),
          const Divider(),
          _Choice(
            label: l10n.appearance,
            selected: ref.watch(themeControllerProvider),
            options: {
              ThemePreference.dark: l10n.appearanceDark,
              ThemePreference.light: l10n.appearanceLight,
            },
            onSelected: ref.read(themeControllerProvider.notifier).select,
          ),
          const Divider(),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: Spacing.md,
              vertical: Spacing.xs,
            ),
            title: Text(l10n.openSourceLicenses),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => showLicensePage(
              context: context,
              applicationName: l10n.centerName,
              useRootNavigator: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _Choice<T extends Object> extends StatelessWidget {
  const _Choice({
    required this.label,
    required this.selected,
    required this.options,
    required this.onSelected,
  });

  final String label;
  final T selected;
  final Map<T, String> options;
  final Future<Result<void>> Function(T value) onSelected;

  Future<void> _select(BuildContext context, T value) async {
    final messenger = ScaffoldMessenger.of(context);
    final result = await onSelected(value);
    if (result is Failed<void> && context.mounted) {
      messenger.showSnackBar(
        SnackBar(content: Text(SharedL10n.of(context).settingNotSaved)),
      );
    }
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(Spacing.md),
    child: Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: Spacing.md,
      runSpacing: Spacing.sm,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyLarge),
        SegmentedButton<T>(
          showSelectedIcon: false,
          segments: [
            for (final MapEntry(:key, :value) in options.entries)
              ButtonSegment(value: key, label: Text(value)),
          ],
          selected: {selected},
          onSelectionChanged: (values) => _select(context, values.single),
        ),
      ],
    ),
  );
}
