import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../l10n/admin_l10n.dart';
import '../state.dart';

/// Today, the last 7 or 30 days, or any period up to a year.
class PeriodPicker extends StatelessWidget {
  const PeriodPicker({required this.value, required this.onChanged, super.key});

  final Period value;
  final ValueChanged<Period> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final today = baghdadToday();
    final presets =
        [(l10n.today, 1), (l10n.last7Days, 7), (l10n.last30Days, 30)].map(
          (preset) => (
            preset.$1,
            (
              from: DateTime(
                today.year,
                today.month,
                today.day - preset.$2 + 1,
              ),
              to: today,
            ),
          ),
        );
    final custom = presets.every((preset) => preset.$2 != value);
    return Wrap(
      spacing: Spacing.sm,
      runSpacing: Spacing.sm,
      children: [
        for (final (label, period) in presets)
          ChoiceChip(
            label: Text(label),
            selected: period == value,
            onSelected: (_) => onChanged(period),
          ),
        ChoiceChip(
          avatar: const Icon(Icons.date_range_outlined),
          showCheckmark: false,
          label: Text(
            custom
                ? '${context.formatDay(value.from)} – '
                      '${context.formatDay(value.to)}'
                : l10n.customPeriod,
          ),
          selected: custom,
          onSelected: (_) async {
            final picked = await showDateRangePicker(
              context: context,
              firstDate: DateTime(today.year - 5),
              lastDate: today,
              initialDateRange: DateTimeRange(start: value.from, end: value.to),
            );
            if (picked == null || !context.mounted) return;
            if (picked.duration.inDays > 366) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(l10n.periodTooLong)));
              return;
            }
            onChanged((from: picked.start, to: picked.end));
          },
        ),
      ],
    );
  }
}

class TopList extends StatelessWidget {
  const TopList({
    required this.title,
    required this.value,
    required this.onRetry,
    this.limit = 10,
    super.key,
  });

  final String title;
  final AsyncValue<List<TopItem>> value;
  final VoidCallback onRetry;
  final int limit;

  @override
  Widget build(BuildContext context) => PaddedCard(
    children: [
      Text(title, style: Theme.of(context).textTheme.titleMedium),
      AsyncView(
        value: value,
        onRetry: onRetry,
        builder: (items) => items.isEmpty
            ? Text(AdminL10n.of(context).noneInPeriod)
            : Column(
                children: [
                  for (final item in items.take(limit))
                    InfoRow(
                      label:
                          '${context.pick(item.nameAr, item.nameEn)}'
                          ' × ${item.count}',
                      value: context.money(item.revenue),
                    ),
                ],
              ),
      ),
    ],
  );
}
