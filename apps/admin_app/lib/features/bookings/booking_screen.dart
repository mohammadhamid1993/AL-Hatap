import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';
import 'package:validators/validators.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import 'booking_actions.dart';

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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final customer = booking.customer;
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
        BookingExtras(booking),
        ReviewOf(bookingId: booking.id),
        BookingButtons(booking),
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
                    // Written by the server when a booking moves.
                    note: event.note == 'rescheduled' ? l10n.moved : event.note,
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
              if (profileId case final id? when ref.may(StaffArea.customers))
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
