import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../state.dart';
import '../../widgets/common.dart';

void _changed(WidgetRef ref, Booking booking) => ref
  ..invalidate(bookingProvider(booking.id))
  ..invalidate(bookingsProvider)
  ..invalidate(waitingBookingsProvider)
  ..invalidate(dashboardProvider);

/// The next step of a booking and the way out of it, in one tap each.
class BookingButtons extends ConsumerWidget {
  const BookingButtons(this.booking, {super.key});

  final Booking booking;

  Future<void> _set(WidgetRef ref, BookingStatus status, {String? note}) async {
    try {
      await ref
          .read(operationsRepositoryProvider)
          .setBookingStatus(booking.id, status, note: note);
    } finally {
      // Someone else may have changed it first.
      _changed(ref, booking);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    if (!ref.may(StaffArea.bookings) ||
        booking.status == BookingStatus.completed ||
        booking.status == BookingStatus.cancelled) {
      return const SizedBox.shrink();
    }
    final waiting = booking.status == BookingStatus.pending;
    final cancel = waiting ? l10n.rejectBooking : l10n.cancelBooking;
    return Wrap(
      spacing: Spacing.sm,
      runSpacing: Spacing.sm,
      children: [
        switch (booking.status) {
          BookingStatus.pending => ActionButton(
            label: l10n.confirmBooking,
            icon: Icons.check,
            onPressed: () => _set(ref, BookingStatus.confirmed),
          ),
          BookingStatus.confirmed => ActionButton(
            label: l10n.startWork,
            onPressed: () => _set(ref, BookingStatus.inProgress),
          ),
          _ => FilledButton(
            onPressed: () async {
              if (await showCompleteDialog(context, ref, booking)) {
                _changed(ref, booking);
              }
            },
            child: Text(l10n.completeBooking),
          ),
        },
        if (booking.status != BookingStatus.inProgress)
          OutlinedButton(
            onPressed: () async {
              if (await _askTime(context, ref, booking)) _changed(ref, booking);
            },
            child: Text(l10n.moveBooking),
          ),
        OutlinedButton(
          onPressed: () => askReason(
            context,
            title: cancel,
            suggestions: [l10n.reasonFull, l10n.reasonClosed, l10n.reasonParts],
            onSubmit: (reason) =>
                _set(ref, BookingStatus.cancelled, note: reason),
          ),
          child: Text(cancel),
        ),
      ],
    );
  }
}

/// Moves the booking to a free time. The customer is told by the server.
Future<bool> _askTime(BuildContext context, WidgetRef ref, Booking booking) {
  final l10n = AdminL10n.of(context);
  final today = baghdadToday();
  final booked = dayOf(booking.startsAt);
  var day = booked.isBefore(today) ? today : booked;
  DateTime? time;
  return showFormDialog(
    context,
    title: l10n.moveBooking,
    fields: (context, setState) => [
      DateField(
        label: l10n.date,
        value: day,
        first: today,
        onChanged: (value) => setState(() {
          day = value!;
          time = null;
        }),
      ),
      FormField<DateTime>(
        key: ValueKey(day),
        validator: (_) => time == null ? l10n.chooseTime : null,
        builder: (field) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Spacing.sm,
          children: [
            _FreeTimes(
              bookingId: booking.id,
              day: day,
              selected: time,
              onSelected: (value) => setState(() => time = value),
            ),
            if (field.errorText case final error?)
              Text(
                error,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
          ],
        ),
      ),
    ],
    onSave: () =>
        ref.read(bookingRepositoryProvider).reschedule(booking.id, time!),
  );
}

class _FreeTimes extends ConsumerWidget {
  const _FreeTimes({
    required this.bookingId,
    required this.day,
    required this.selected,
    required this.onSelected,
  });

  final String bookingId;
  final DateTime day;
  final DateTime? selected;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final times = freeTimesProvider((bookingId: bookingId, day: day));
    return AsyncView(
      value: ref.watch(times),
      onRetry: () => ref.invalidate(times),
      builder: (times) => times.isEmpty
          ? Text(AdminL10n.of(context).noFreeTimes)
          : Wrap(
              spacing: Spacing.sm,
              runSpacing: Spacing.sm,
              children: [
                for (final time in times)
                  ChoiceChip(
                    label: Text(context.formatTime(time)),
                    selected: time == selected,
                    onSelected: (_) => onSelected(time),
                  ),
              ],
            ),
    );
  }
}

/// Faults found while working, and whether the customer agreed to pay for them.
class BookingExtras extends ConsumerWidget {
  const BookingExtras(this.booking, {super.key});

  final Booking booking;

  Future<void> _propose(BuildContext context, WidgetRef ref) async {
    final l10n = AdminL10n.of(context);
    final name = TextEditingController();
    final price = TextEditingController();
    final note = TextEditingController();
    final sent = await showFormDialog(
      context,
      title: l10n.addExtra,
      action: l10n.askCustomer,
      fields: (_, _) => [
        Text(l10n.extraHelp),
        AppTextField(
          controller: name,
          label: l10n.extraName,
          required: true,
          maxLength: 100,
        ),
        NumberField(controller: price, label: l10n.price, min: 1),
        AppTextField(
          controller: note,
          label: l10n.noteOptional,
          maxLength: 500,
          maxLines: 2,
        ),
      ],
      onSave: () => ref
          .read(operationsRepositoryProvider)
          .proposeExtra(
            bookingId: booking.id,
            name: name.text.trim(),
            price: int.parse(price.text),
            note: optionalText(note),
          ),
    );
    if (sent) _changed(ref, booking);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final canAsk =
        ref.may(StaffArea.bookings) &&
        booking.customer?.userId != null &&
        (booking.status == BookingStatus.confirmed ||
            booking.status == BookingStatus.inProgress);
    if (!canAsk && booking.extras.isEmpty) return const SizedBox.shrink();
    return PaddedCard(
      children: [
        Text(l10n.extras, style: Theme.of(context).textTheme.titleMedium),
        for (final extra in booking.extras) ...[
          const SizedBox(height: Spacing.sm),
          InfoRow(label: extra.name, value: context.money(extra.price)),
          if (extra.note case final note?) Text(note),
          Wrap(
            spacing: Spacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              StatusChip(
                label: l10n.extraStatus(extra.status.name),
                color: switch (extra.status) {
                  ExtraStatus.waiting => StatusColors.of(context).warning,
                  ExtraStatus.accepted => StatusColors.of(context).success,
                  ExtraStatus.declined => Theme.of(context).colorScheme.error,
                  ExtraStatus.withdrawn => Theme.of(
                    context,
                  ).colorScheme.onSurfaceVariant,
                },
              ),
              if (extra.status == ExtraStatus.waiting &&
                  ref.may(StaffArea.bookings))
                ActionButton(
                  label: l10n.withdraw,
                  style: ActionStyle.text,
                  onPressed: () async {
                    try {
                      await ref
                          .read(operationsRepositoryProvider)
                          .withdrawExtra(extra.id);
                    } finally {
                      _changed(ref, booking);
                    }
                  },
                ),
            ],
          ),
        ],
        if (canAsk) ...[
          const SizedBox(height: Spacing.sm),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: OutlinedButton.icon(
              onPressed: () => _propose(context, ref),
              icon: const Icon(Icons.add),
              label: Text(l10n.addExtra),
            ),
          ),
        ],
      ],
    );
  }
}

/// Asks what was paid for each service, then ends the booking.
Future<bool> showCompleteDialog(
  BuildContext context,
  WidgetRef ref,
  Booking booking,
) {
  final l10n = AdminL10n.of(context);
  final requestId = RequestId();
  final paid = {
    for (final service in booking.services)
      service.id: TextEditingController(text: '${service.price}'),
  };
  // The reward goes to the first oil change, as on the server.
  final rewarded =
      (booking.services.where((s) => s.countsForLoyalty).toList()
            ..sort((a, b) => a.id.compareTo(b.id)))
          .firstOrNull
          ?.id;
  var useReward = booking.useReward && rewarded != null;

  return showFormDialog(
    context,
    title: l10n.completeBooking,
    action: l10n.completeBooking,
    fields: (context, setState) => [
      Text(l10n.completeIntro),
      // Recorded by the server at the price the customer agreed to.
      for (final extra in booking.extras)
        if (extra.status == ExtraStatus.accepted)
          InfoRow(label: extra.name, value: context.money(extra.price)),
      if (rewarded != null)
        Toggle(
          label: l10n.rewardUse,
          value: useReward,
          onChanged: (value) => setState(() => useReward = value),
        ),
      for (final service in booking.services)
        if (useReward && service.id == rewarded)
          InfoRow(
            label: context.pick(service.nameAr, service.nameEn),
            value: SharedL10n.of(context).free,
          )
        else
          NumberField(
            controller: paid[service.id]!,
            label: context.pick(service.nameAr, service.nameEn),
          ),
    ],
    onSave: () => withReward(
      context,
      useReward: useReward,
      send: ({required use, required ignore}) {
        final amounts = {
          for (final MapEntry(:key, :value) in paid.entries)
            key: use && key == rewarded ? 0 : int.parse(value.text),
        };
        return ref
            .read(operationsRepositoryProvider)
            .completeBooking(
              requestId: requestId.forContent([amounts, use, ignore]),
              id: booking.id,
              amounts: amounts,
              useReward: use,
              ignoreReward: ignore,
            );
      },
    ),
  );
}
