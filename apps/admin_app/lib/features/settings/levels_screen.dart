import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../state.dart';
import '../../widgets/common.dart';

/// How many visits each level takes and what it gives.
class LevelsScreen extends ConsumerWidget {
  const LevelsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => PageFrame(
    title: AdminL10n.of(context).levels,
    maxWidth: 640,
    children: [
      Text(AdminL10n.of(context).levelsHelp),
      const SizedBox(height: Spacing.md),
      AsyncView(
        value: ref.watch(levelsProvider),
        onRetry: () => ref.invalidate(levelsProvider),
        builder: _LevelsForm.new,
      ),
    ],
  );
}

class _LevelsForm extends ConsumerStatefulWidget {
  const _LevelsForm(this.levels);

  final List<CustomerLevel> levels;

  @override
  ConsumerState<_LevelsForm> createState() => _LevelsFormState();
}

class _LevelsFormState extends ConsumerState<_LevelsForm> {
  final _form = GlobalKey<FormState>();
  late final _fields = [
    for (final level in widget.levels)
      (
        id: level.id,
        visits: TextEditingController(text: '${level.minVisits}'),
        perksAr: TextEditingController(text: level.perksAr),
        perksEn: TextEditingController(text: level.perksEn),
      ),
  ];

  @override
  void dispose() {
    for (final level in _fields) {
      level.visits.dispose();
      level.perksAr.dispose();
      level.perksEn.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final saved = SharedL10n.of(context).saved;
    await ref.read(centreRepositoryProvider).saveLevels([
      for (final level in _fields)
        CustomerLevel(
          id: level.id,
          minVisits: int.parse(level.visits.text),
          perksAr: optionalText(level.perksAr),
          perksEn: optionalText(level.perksEn),
        ),
    ]);
    ref.invalidate(levelsProvider);
    messenger.showSnackBar(SnackBar(content: Text(saved)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          for (final level in _fields)
            PaddedCard(
              children: [
                Text(
                  l10n.levelName(level.id.name),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: Spacing.md),
                NumberField(
                  controller: level.visits,
                  label: l10n.levelVisits,
                  min: 1,
                  max: 1000,
                ),
                const SizedBox(height: Spacing.md),
                AppTextField(
                  controller: level.perksAr,
                  label: l10n.perksAr,
                  maxLength: 300,
                ),
                const SizedBox(height: Spacing.md),
                AppTextField(
                  controller: level.perksEn,
                  label: l10n.perksEn,
                  maxLength: 300,
                  ltr: true,
                ),
              ],
            ),
          ActionButton(label: SharedL10n.of(context).save, onPressed: _save),
        ],
      ),
    );
  }
}
