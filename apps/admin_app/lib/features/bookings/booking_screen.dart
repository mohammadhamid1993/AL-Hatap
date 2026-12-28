import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';
import 'package:validators/validators.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class BookingScreen extends ConsumerWidget {
  const BookingScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final booking = ref.watch(bookingProvider(id));
    return PageFrame(
      title: switch (booking.value) {
        final b? => l10n.bookingNumber(b.bookingNumber),
        null => l10n.bookings,
      },
      maxWidth: 720,
      onRefresh: () => ref.refresh(bookingProvider(id).future),
      children: [
        if (booking.hasValue && booking.value == null)
          const NothingHere()
        else
          AsyncView(
            value: booking,
            onRetry: () => ref.invalidate(bookingProvider(id)),
            builder: (booking) => _Details(booking!),
          ),
      ],
    );
  }
}

class _Details extends ConsumerWidget {
  const _Details(this.booking);

  final Booking booking;

  void _changed(WidgetRef ref) => ref
    ..invalidate(bookingProvider(booking.id))
    ..invalidate(bookingsProvider)
    ..invalidate(waitingBookingsProvider)
    ..invalidate(dashboardProvider);

  Future<void> _set(WidgetRef ref, BookingStatus status, {String? note}) async {
    try {
      await ref
          .read(operationsRepositoryProvider)
          .setBookingStatus(booking.id, status, note: note);
    } finally {
      // Someone else may have changed it first.
      _changed(ref);
    }
  }

  Future<void> _complete(BuildContext context, WidgetRef ref) async {
    if (await showCompleteDialog(context, ref, booking)) _changed(ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final customer = booking.customer;
    final open =
        booking.status != BookingStatus.completed &&
        booking.status != BookingStatus.cancelled;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        PaddedCard(
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: BookingStatusChip(booking.status),
            ),
            const SizedBox(height: Spacing.sm),
            Text(
              '${context.formatDateTime(booking.startsAt)} – '
              '${context.formatTime(booking.endsAt)}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if (booking.vehicle case final vehicle?)
              Text('${vehicle.title(context)} · ${vehicle.plateNumber}'),
            if (booking.customerNote case final note?)
              InfoRow(label: l10n.customerNote, value: note),
            if (booking.cancelReason case final reason?)
              InfoRow(label: l10n.reason, value: reason),
          ],
        ),
        CustomerCard(
          profileId: customer?.id,
          name: customer?.fullName,
          phone: customer?.phone,
          message: l10n.bookingMessage(
            '${booking.bookingNumber}',
            context.formatDateTime(booking.startsAt),
            shared.bookingStatus(booking.status.wireValue),
          ),
        ),
        PaddedCard(
          children: [
            for (final service in booking.services)
              InfoRow(
                label: context.pick(service.nameAr, service.nameEn),
                value: service.priceIsStarting
                    ? l10n.priceFrom(context.money(service.price))
                    : context.money(service.price),
              ),
            if (booking.useReward)
              InfoRow(label: l10n.rewardRequested, value: shared.free),
          ],
        ),
        ReviewOf(bookingId: booking.id),
        if (open)
          Wrap(
            spacing: Spacing.sm,
            runSpacing: Spacing.sm,
            children: [
              switch (booking.status) {
                BookingStatus.pending => ActionButton(
                  label: l10n.confirmBooking,
                  onPressed: () => _set(ref, BookingStatus.confirmed),
                ),
                BookingStatus.confirmed => ActionButton(
                  label: l10n.startWork,
                  onPressed: () => _set(ref, BookingStatus.inProgress),
                ),
                _ => FilledButton(
                  onPressed: () => _complete(context, ref),
                  child: Text(l10n.completeBooking),
                ),
              },
              OutlinedButton(
                onPressed: () => askReason(
                  context,
                  title: l10n.cancelBooking,
                  onSubmit: (reason) =>
                      _set(ref, BookingStatus.cancelled, note: reason),
                ),
                child: Text(l10n.cancelBooking),
              ),
            ],
          ),
        PaddedCard(
          children: [
            Text(l10n.history, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: Spacing.sm),
            Timeline(
              events: [
                for (final event in booking.history)
                  (
                    label: shared.bookingStatus(event.status.wireValue),
                    at: event.createdAt,
                    note: event.note,
                  ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}

/// Who a booking or order belongs to, with the ways to reach them.
class CustomerCard extends ConsumerWidget {
  const CustomerCard({
    required this.profileId,
    required this.name,
    required this.phone,
    required this.message,
    super.key,
  });

  final String? profileId;
  final String? name;
  final String? phone;

  /// Ready to send, and editable in WhatsApp.
  final String message;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final phone = this.phone;
    return PaddedCard(
      children: [
        Text(
          name ?? l10n.deletedCustomer,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        if (phone != null) ...[
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              localIraqiPhone(phone),
              textDirection: TextDirection.ltr,
            ),
          ),
          const SizedBox(height: Spacing.sm),
          Wrap(
            spacing: Spacing.sm,
            runSpacing: Spacing.sm,
            children: [
              OutlinedButton.icon(
                onPressed: () =>
                    openLink(context, ref, whatsAppLink(phone, message)),
                icon: const Icon(Icons.chat_outlined),
                label: Text(l10n.sendWhatsApp),
              ),
              OutlinedButton.icon(
                onPressed: () =>
                    openLink(context, ref, Uri(scheme: 'tel', path: phone)),
                icon: const Icon(Icons.call_outlined),
                label: Text(l10n.call),
              ),
              if (profileId case final id?)
                TextButton(
                  onPressed: () => context.go(Routes.customer(id)),
                  child: Text(l10n.openCustomer),
                ),
            ],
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
