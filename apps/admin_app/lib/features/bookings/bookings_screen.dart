import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../state.dart';
import 'booking_card.dart';

enum _View { waiting, day, week, month }

class BookingsScreen extends ConsumerStatefulWidget {
  const BookingsScreen({super.key});

  @override
  ConsumerState<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends ConsumerState<BookingsScreen> {
  _View _view = _View.day;
  DateTime _day = baghdadToday();

  Period get _period => switch (_view) {
    _View.waiting || _View.day => (from: _day, to: _day),
    // Weeks start on Sunday.
    _View.week => (
      from: DateTime(_day.year, _day.month, _day.day - _day.weekday % 7),
      to: DateTime(_day.year, _day.month, _day.day - _day.weekday % 7 + 6),
    ),
    _View.month => (
      from: DateTime(_day.year, _day.month),
      to: DateTime(_day.year, _day.month + 1, 0),
    ),
  };

  void _move(int by) => setState(() {
    _day = switch (_view) {
      _View.week => DateTime(_day.year, _day.month, _day.day + 7 * by),
      _View.month => DateTime(_day.year, _day.month + by),
      _ => DateTime(_day.year, _day.month, _day.day + by),
    };
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final localizations = MaterialLocalizations.of(context);
    final period = _period;
    final provider = _view == _View.waiting
        ? waitingBookingsProvider
        : bookingsProvider(period);
    return PageFrame(
      title: l10n.bookings,
      onRefresh: () => ref.refresh(provider.future),
      children: [
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            for (final (view, label) in [
              (_View.waiting, l10n.waiting),
              (_View.day, l10n.day),
              (_View.week, l10n.week),
              (_View.month, l10n.month),
            ])
              ChoiceChip(
                label: Text(label),
                selected: view == _view,
                onSelected: (_) => setState(() => _view = view),
              ),
          ],
        ),
        const SizedBox(height: Spacing.md),
        if (_view != _View.waiting) ...[
          Row(
            spacing: Spacing.sm,
            children: [
              IconButton(
                onPressed: () => _move(-1),
                tooltip: localizations.previousPageTooltip,
                icon: const Icon(Icons.chevron_left),
              ),
              Expanded(
                child: Text(
                  switch (_view) {
                    _View.day => context.formatDay(_day),
                    _View.month => context.formatMonth(_day),
                    _ =>
                      '${context.formatDay(period.from)} – '
                          '${context.formatDay(period.to)}',
                  },
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                onPressed: () => _move(1),
                tooltip: localizations.nextPageTooltip,
                icon: const Icon(Icons.chevron_right),
              ),
              TextButton(
                onPressed: () => setState(() => _day = baghdadToday()),
                child: Text(l10n.today),
              ),
            ],
          ),
          const SizedBox(height: Spacing.md),
        ],
        AsyncView(
          value: ref.watch(provider),
          onRetry: () => ref.invalidate(provider),
          builder: (bookings) => switch (_view) {
            _View.month => _Month(
              month: _day,
              bookings: bookings,
              onDay: (day) => setState(() {
                _day = day;
                _view = _View.day;
              }),
            ),
            _ when bookings.isEmpty => EmptyState(
              icon: Icons.event_available_outlined,
              title: l10n.noBookings,
              message: _view == _View.waiting
                  ? l10n.nothingWaiting
                  : l10n.noBookingsMessage,
            ),
            _View.week => _Week(from: period.from, bookings: bookings),
            _View.day => _Day(day: _day, bookings: bookings),
            _ => ResponsiveGrid(
              minItemWidth: 300,
              children: [for (final booking in bookings) BookingCard(booking)],
            ),
          },
        ),
      ],
    );
  }
}

bool _isOn(Booking booking, DateTime day) {
  final starts = baghdadTime(booking.startsAt);
  return DateTime(starts.year, starts.month, starts.day) == day;
}

/// The day hour by hour, with the free hours between.
class _Day extends ConsumerWidget {
  const _Day({required this.day, required this.bookings});

  final DateTime day;
  final List<Booking> bookings;

  static int _hourOf(Booking booking) => baghdadTime(booking.startsAt).hour;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final theme = Theme.of(context);
    final hours = {
      for (final booking in bookings) _hourOf(booking),
      // "08:00:00"; one that closes at 18:00 takes nobody at 18.
      for (final open
          in ref.watch(businessHoursProvider).value ?? const <BusinessHours>[])
        if (open.weekday == day.weekday % 7)
          for (
            var hour = int.parse(open.opensAt.substring(0, 2));
            hour * 60 < _minutes(open.closesAt);
            hour++
          )
            hour,
    }.toList()..sort();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final hour in hours) ...[
          const Divider(height: Spacing.md),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Spacing.md,
            children: [
              SizedBox(
                width: MediaQuery.textScalerOf(context).scale(56),
                child: Text(
                  context.formatTime(
                    fromBaghdadTime(
                      DateTime(day.year, day.month, day.day, hour),
                    ),
                  ),
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
              Expanded(
                child: bookings.any((b) => _hourOf(b) == hour)
                    ? ResponsiveGrid(
                        minItemWidth: 260,
                        children: [
                          for (final booking in bookings)
                            if (_hourOf(booking) == hour)
                              BookingCard(booking, timeOnly: true),
                        ],
                      )
                    : Text(
                        l10n.freeHour,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  static int _minutes(String time) =>
      int.parse(time.substring(0, 2)) * 60 + int.parse(time.substring(3, 5));
}

class _Week extends StatelessWidget {
  const _Week({required this.from, required this.bookings});

  final DateTime from;
  final List<Booking> bookings;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (var i = 0; i < 7; i++)
        if (DateTime(from.year, from.month, from.day + i) case final day
            when bookings.any((b) => _isOn(b, day))) ...[
          SectionTitle(context.formatDay(day)),
          ResponsiveGrid(
            minItemWidth: 300,
            children: [
              for (final booking in bookings)
                if (_isOn(booking, day)) BookingCard(booking, timeOnly: true),
            ],
          ),
        ],
    ],
  );
}

class _Month extends StatelessWidget {
  const _Month({
    required this.month,
    required this.bookings,
    required this.onDay,
  });

  final DateTime month;
  final List<Booking> bookings;
  final ValueChanged<DateTime> onDay;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AdminL10n.of(context);
    final offset = DateTime(month.year, month.month).weekday % 7;
    final length = DateTime(month.year, month.month + 1, 0).day;
    final names = MaterialLocalizations.of(context).narrowWeekdays;
    final open = bookings.where((b) => b.status != BookingStatus.cancelled);

    Widget cell(int index) {
      final number = index - offset + 1;
      if (number < 1 || number > length) return const SizedBox.shrink();
      final day = DateTime(month.year, month.month, number);
      final count = open.where((b) => _isOn(b, day)).length;
      return Semantics(
        button: true,
        label: '${context.formatDay(day)}: ${l10n.bookingCount(count)}',
        excludeSemantics: true,
        child: Card(
          margin: const EdgeInsets.all(2),
          child: InkWell(
            onTap: () => onDay(day),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: Spacing.sm),
              child: Column(
                children: [
                  Text(
                    '$number',
                    style: day == baghdadToday()
                        ? theme.textTheme.titleMedium?.copyWith(
                            color: theme.colorScheme.secondary,
                          )
                        : theme.textTheme.bodyMedium,
                  ),
                  Text(
                    count == 0 ? '' : '$count',
                    style: theme.textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Column(
      children: [
        Row(
          children: [
            for (var i = 0; i < 7; i++)
              Expanded(child: Text(names[i], textAlign: TextAlign.center)),
          ],
        ),
        for (var row = 0; row < offset + length; row += 7)
          Row(
            children: [
              for (var i = row; i < row + 7; i++) Expanded(child: cell(i)),
            ],
          ),
        const SizedBox(height: Spacing.sm),
        Text(l10n.monthHint, style: theme.textTheme.bodySmall),
      ],
    );
  }
}
