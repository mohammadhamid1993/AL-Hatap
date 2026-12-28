import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

bool isOpen(Booking booking) =>
    booking.status == BookingStatus.pending ||
    booking.status == BookingStatus.confirmed;

/// Whether the customer may still move or cancel it in the app.
bool canChange(Booking booking, BookingSettings settings) =>
    isOpen(booking) &&
    DateTime.now().isBefore(
      booking.startsAt.subtract(
        Duration(minutes: settings.cancelCutoffMinutes),
      ),
    );

Future<void> cancelBooking(
  BuildContext context,
  WidgetRef ref,
  Booking booking,
) async {
  final l10n = CustomerL10n.of(context);
  if (!await confirm(
    context,
    title: l10n.cancelBooking,
    message: l10n.cancelBookingMessage,
    action: l10n.cancelBooking,
  )) {
    return;
  }
  try {
    await ref.read(bookingRepositoryProvider).cancel(booking.id);
  } finally {
    ref.invalidate(bookingsProvider);
  }
}

/// The soonest visit, with what one does about it. Whoever has none coming
/// gets their last one again in two taps.
class NextVisit extends ConsumerWidget {
  const NextVisit({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookings = ref.watch(bookingsProvider).value ?? const [];
    final coming = [
      for (final booking in bookings)
        // Someone may have forgotten to finish an old one.
        if (!booking.status.isFinal &&
            booking.startsAt.isAfter(
              DateTime.now().subtract(const Duration(hours: 12)),
            ))
          booking,
    ]..sort((a, b) => a.startsAt.compareTo(b.startsAt));
    if (coming.firstOrNull case final next?) return _Next(next);
    final last = bookings
        .where((b) => b.status == BookingStatus.completed)
        .firstOrNull;
    return last == null ? const SizedBox.shrink() : _Again(last);
  }
}

String _names(BuildContext context, Booking booking) =>
    booking.services.map((s) => context.pick(s.nameAr, s.nameEn)).join(' · ');

class _Next extends ConsumerWidget {
  const _Next(this.booking);

  final Booking booking;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final settings = ref.watch(bookingSettingsProvider).value;
    final canMove = settings != null && canChange(booking, settings);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l10n.nextVisit),
        _Ticket(booking),
        const SizedBox(height: Spacing.sm),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            const DirectionsButton(),
            if (canMove) ...[
              OutlinedButton.icon(
                onPressed: () => context.go(Routes.bookingTime(booking.id)),
                icon: const Icon(Icons.edit_calendar_outlined),
                label: Text(l10n.changeTime),
              ),
              ActionButton(
                label: l10n.cancelBooking,
                style: ActionStyle.text,
                onPressed: () => cancelBooking(context, ref, booking),
              ),
            ],
          ],
        ),
      ],
    );
  }
}

/// The visit as a ticket: its day on gold, the rest on red.
class _Ticket extends StatelessWidget {
  const _Ticket(this.booking);

  final Booking booking;

  @override
  Widget build(BuildContext context) => Theme(
    data: BrandTheme.dark,
    child: Builder(builder: _build),
  );

  Widget _build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final text = Theme.of(context).textTheme;
    final day = baghdadTime(booking.startsAt);
    final waiting = booking.extras.any((e) => e.status == ExtraStatus.waiting);
    return Material(
      shape: BrandTheme.cardShape,
      clipBehavior: Clip.antiAlias,
      child: Ink(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentDirectional.centerEnd,
            end: AlignmentDirectional.centerStart,
            colors: [BrandColors.maroon, Color(0xFFB5141D)],
          ),
        ),
        child: InkWell(
          onTap: () => context.go(Routes.booking(booking.id)),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ExcludeSemantics(
                  child: ColoredBox(
                    color: BrandColors.gold,
                    child: Padding(
                      padding: const EdgeInsets.all(Spacing.md),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '${day.day}',
                            style: text.headlineMedium?.copyWith(
                              color: BrandColors.black,
                              height: 1.1,
                            ),
                          ),
                          Text(
                            context.formatMonthName(day),
                            style: text.labelMedium?.copyWith(
                              color: BrandColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(Spacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TimeLeft(booking.startsAt, style: text.titleLarge),
                        Text(
                          context.formatDateTime(booking.startsAt),
                          style: text.titleSmall,
                        ),
                        Text(
                          [
                            _names(context, booking),
                            ?booking.vehicle?.title(context),
                          ].where((part) => part.isNotEmpty).join(' · '),
                          style: text.bodySmall,
                        ),
                        Text(
                          waiting
                              ? l10n.extraWaiting
                              : SharedL10n.of(context)
                                    .bookingStatus(booking.status.wireValue),
                          style: text.titleSmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Again extends StatelessWidget {
  const _Again(this.booking);

  final Booking booking;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: Spacing.md),
    child: Card(
      child: ListTile(
        leading: const Icon(Icons.bolt, color: BrandColors.gold),
        title: Text(CustomerL10n.of(context).quickBooking),
        subtitle: Text(
          [
            _names(context, booking),
            ?booking.vehicle?.title(context),
          ].join(' · '),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: () => context.go(
          Routes.bookAgain([
            for (final service in booking.services) service.serviceId,
          ], booking.vehicle?.id),
        ),
      ),
    ),
  );
}

/// How long until [at], to the minute on its last day.
class TimeLeft extends StatefulWidget {
  const TimeLeft(this.at, {this.style, super.key});

  final DateTime at;
  final TextStyle? style;

  @override
  State<TimeLeft> createState() => _TimeLeftState();
}

class _TimeLeftState extends State<TimeLeft> {
  late final _timer = Timer.periodic(
    const Duration(minutes: 1),
    (_) => setState(() {}),
  );

  @override
  void initState() {
    super.initState();
    _timer;
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final left = widget.at.difference(DateTime.now());
    final at = baghdadTime(widget.at);
    final today = baghdadToday();
    final days = DateTime.utc(
      at.year,
      at.month,
      at.day,
    ).difference(DateTime.utc(today.year, today.month, today.day)).inDays;
    return Text(switch (days) {
      _ when left.isNegative => l10n.nowDue,
      0 when left.inHours == 0 => l10n.inMinutes('${left.inMinutes + 1}'),
      0 => l10n.inHours('${left.inHours}', '${left.inMinutes % 60}'),
      1 => l10n.tomorrow,
      _ => l10n.inDays(days),
    }, style: widget.style);
  }
}
