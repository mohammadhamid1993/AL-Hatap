import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../vehicles/vehicle_form.dart';

/// How far each car is from its next oil change.
class OilBoard extends ConsumerWidget {
  const OilBoard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reminders = ref.watch(oilRemindersProvider).value;
    if (reminders == null || ref.watch(userIdProvider) == null) {
      return const SizedBox.shrink();
    }
    final l10n = CustomerL10n.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l10n.oilTitle),
        if (reminders.isEmpty)
          PaddedCard(
            children: [
              Row(
                spacing: Spacing.md,
                children: [
                  const _Drop(),
                  Expanded(child: Text(l10n.oilNone)),
                ],
              ),
            ],
          )
        else
          ResponsiveGrid(
            minItemWidth: 300,
            children: [for (final item in reminders) OilCard(item)],
          ),
      ],
    );
  }
}

class _Drop extends StatelessWidget {
  const _Drop();

  @override
  Widget build(BuildContext context) => Container(
    width: 48,
    height: 48,
    decoration: BoxDecoration(
      color: BrandColors.amber.withValues(alpha: 0.2),
      borderRadius: Radii.control,
    ),
    child: Icon(
      Icons.oil_barrel_outlined,
      color: Theme.of(context).colorScheme.onSurface,
    ),
  );
}

class OilCard extends StatelessWidget {
  const OilCard(this.reminder, {super.key});

  final OilReminder reminder;

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final theme = Theme.of(context);
    final colors = StatusColors.of(context);
    final today = baghdadToday();
    final left = reminder.daysLeft(today);
    final progress = reminder.progress(today);
    final color = switch (left) {
      < 0 => theme.colorScheme.error,
      <= 7 => colors.warning,
      _ => colors.success,
    };
    final grey = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return PaddedCard(
      children: [
        Row(
          spacing: Spacing.md,
          children: [
            if (reminder.vehicle?.imagePath case final path?)
              ClipRRect(
                borderRadius: Radii.control,
                child: SizedBox.square(
                  dimension: 48,
                  child: VehiclePhoto(path),
                ),
              )
            else
              const _Drop(),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    reminder.vehicle?.title(context) ?? l10n.oilOther,
                    style: theme.textTheme.titleMedium,
                  ),
                  Text(
                    !reminder.isEnabled
                        ? l10n.oilOff
                        : left < 0
                        ? l10n.oilDaysLate(-left)
                        : l10n.oilDaysLeft(left),
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: reminder.isEnabled ? color : null,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: Spacing.md),
        TweenAnimationBuilder(
          tween: Tween(begin: 0.0, end: progress),
          duration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 900),
          curve: Curves.easeOutCubic,
          builder: (context, value, _) => LinearProgressIndicator(
            value: value,
            minHeight: 12,
            borderRadius: Radii.control,
            color: color,
            backgroundColor: theme.colorScheme.surfaceContainerHighest,
            semanticsLabel: l10n.oilTitle,
            semanticsValue: '${(progress * 100).round()}%',
          ),
        ),
        const SizedBox(height: Spacing.sm),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: Spacing.md,
          children: [
            Text(
              l10n.oilLast(context.formatShortDay(reminder.changedOn)),
              style: grey,
            ),
            Text(
              l10n.oilDueOn(context.formatShortDay(reminder.dueOn)),
              style: grey,
            ),
          ],
        ),
        const SizedBox(height: Spacing.sm),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            FilledButton(
              onPressed: () =>
                  context.go(Routes.bookAgain(const [], reminder.vehicleId)),
              child: Text(l10n.bookNow),
            ),
            OutlinedButton.icon(
              onPressed: () => _edit(context),
              icon: const Icon(Icons.edit_calendar_outlined),
              label: Text(l10n.oilEdit),
            ),
          ],
        ),
      ],
    );
  }

  Future<void> _edit(BuildContext context) => showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    useSafeArea: true,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _OilEditor(reminder),
  );
}

class _OilEditor extends ConsumerStatefulWidget {
  const _OilEditor(this.reminder);

  final OilReminder reminder;

  @override
  ConsumerState<_OilEditor> createState() => _OilEditorState();
}

class _OilEditorState extends ConsumerState<_OilEditor> {
  late DateTime _due = widget.reminder.dueOn;
  late bool _enabled = widget.reminder.isEnabled;

  Future<void> _pick() async {
    final today = baghdadToday();
    final first = DateTime(today.year, today.month, today.day + 1);
    final picked = await showDatePicker(
      context: context,
      initialDate: _due.isBefore(first) ? first : _due,
      firstDate: first,
      lastDate: DateTime(today.year + 2),
    );
    if (picked != null) setState(() => _due = picked);
  }

  Future<void> _save() async {
    await ref
        .read(customerRepositoryProvider)
        .setOilReminder(widget.reminder.id, dueOn: _due, isEnabled: _enabled);
    ref.invalidate(oilRemindersProvider);
    if (mounted) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(Spacing.lg, 0, Spacing.lg, Spacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          Text(
            widget.reminder.vehicle?.title(context) ?? l10n.oilOther,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Text(l10n.oilDate),
          OutlinedButton.icon(
            onPressed: _pick,
            icon: const Icon(Icons.calendar_today_outlined),
            label: Text(context.formatShortDay(_due)),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.oilRemind),
            subtitle: Text(l10n.oilRemindHelp),
            value: _enabled,
            onChanged: (value) => setState(() => _enabled = value),
          ),
          ActionButton(label: SharedL10n.of(context).save, onPressed: _save),
        ],
      ),
    );
  }
}
