import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';

/// "Today 3:30", so that nobody has to work out a date.
String formatSoon(BuildContext context, DateTime instant) {
  final l10n = CustomerL10n.of(context);
  final day = baghdadTime(instant);
  final name = switch (DateTime.utc(
    day.year,
    day.month,
    day.day,
  ).difference(_utcDay(baghdadToday())).inDays) {
    0 => l10n.today,
    1 => l10n.tomorrow,
    _ => context.formatDay(day),
  };
  return '$name ${context.formatTime(instant)}';
}

DateTime _utcDay(DateTime day) => DateTime.utc(day.year, day.month, day.day);

/// The days the centre is open and, of the chosen one, the free times.
class DayAndTime extends ConsumerStatefulWidget {
  const DayAndTime({
    required this.settings,
    required this.hours,
    required this.slotsOf,
    required this.selected,
    required this.onSelected,
    super.key,
  });

  final BookingSettings settings;
  final List<BusinessHours> hours;
  final ProviderBase<AsyncValue<List<DateTime>>> Function(DateTime day) slotsOf;
  final DateTime? selected;
  final ValueChanged<DateTime?> onSelected;

  @override
  ConsumerState<DayAndTime> createState() => _DayAndTimeState();
}

class _DayAndTimeState extends ConsumerState<DayAndTime> {
  DateTime? _day;

  /// Nobody should start on a day that is over or full. Looks a week ahead.
  DateTime _firstWithTimes(List<DateTime> days) {
    for (final day in days.take(7)) {
      final times = ref.watch(widget.slotsOf(day));
      if (times.value?.isEmpty != true) return day;
    }
    return days.first;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final openDays = {for (final hours in widget.hours) hours.weekday};
    final today = baghdadToday();
    final days = [
      for (var i = 0; i <= widget.settings.maxDaysAhead; i++)
        DateTime(today.year, today.month, today.day + i),
    ].where((day) => openDays.contains(day.weekday % 7)).toList();
    if (days.isEmpty) return Text(l10n.noOpenDays);
    final day = _day ?? _firstWithTimes(days);
    final slots = widget.slotsOf(day);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l10n.chooseDay),
        SizedBox(
          height: MediaQuery.textScalerOf(context).scale(40) + Spacing.md,
          child: SideScroll(
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: days.length,
              separatorBuilder: (_, _) => const SizedBox(width: Spacing.sm),
              itemBuilder: (context, index) => ChoiceChip(
                label: Text(context.formatDay(days[index])),
                selected: day == days[index],
                onSelected: (_) {
                  setState(() => _day = days[index]);
                  widget.onSelected(null);
                },
              ),
            ),
          ),
        ),
        SectionTitle(l10n.chooseTime),
        AsyncView(
          value: ref.watch(slots),
          onRetry: () => ref.invalidate(slots),
          skeleton: SkeletonShape.lines,
          builder: (times) => times.isEmpty
              ? Text(l10n.noSlots)
              : TimeChips(
                  times: times,
                  selected: widget.selected,
                  onSelected: widget.onSelected,
                  label: context.formatTime,
                ),
        ),
      ],
    );
  }
}

class TimeChips extends StatelessWidget {
  const TimeChips({
    required this.times,
    required this.selected,
    required this.onSelected,
    required this.label,
    super.key,
  });

  final List<DateTime> times;
  final DateTime? selected;
  final ValueChanged<DateTime> onSelected;
  final String Function(DateTime time) label;

  @override
  Widget build(BuildContext context) => Wrap(
    spacing: Spacing.sm,
    runSpacing: Spacing.sm,
    children: [
      for (final time in times)
        ChoiceChip(
          label: Text(label(time)),
          selected: time == selected,
          onSelected: (_) => onSelected(time),
        ),
    ],
  );
}
