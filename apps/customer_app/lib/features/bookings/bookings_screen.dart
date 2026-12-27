import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../push/push_controller.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class BookingsScreen extends ConsumerWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final signedIn = ref.watch(userIdProvider) != null;
    return PageFrame(
      title: l10n.bookings,
      maxWidth: 720,
      onRefresh: () => ref.refresh(bookingsProvider.future),
      actions: [
        if (signedIn)
          IconButton.filled(
            onPressed: () => context.go(Routes.newBooking()),
            tooltip: l10n.newBooking,
            icon: const Icon(Icons.add),
          ),
      ],
      children: [
        AccountOnly(
          child: AsyncView(
            value: ref.watch(bookingsProvider),
            onRetry: () => ref.invalidate(bookingsProvider),
            builder: (bookings) => bookings.isEmpty
                ? EmptyState(
                    icon: Icons.event_outlined,
                    title: l10n.bookingsEmptyTitle,
                    message: l10n.bookingsEmptyMessage,
                    action: FilledButton(
                      onPressed: () => context.go(Routes.newBooking()),
                      child: Text(l10n.bookNow),
                    ),
                  )
                : Column(
                    spacing: Spacing.md,
                    children: [
                      for (final booking in bookings) _BookingCard(booking),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard(this.booking);

  final Booking booking;

  @override
  Widget build(BuildContext context) => PaddedCard(
    onTap: () => context.go(Routes.booking(booking.id)),
    children: [
      Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: Spacing.md,
        runSpacing: Spacing.xs,
        children: [
          Text(
            context.formatDateTime(booking.startsAt),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          BookingStatusChip(booking.status),
        ],
      ),
      const SizedBox(height: Spacing.xs),
      Text(
        booking.services
            .map((s) => context.pick(s.nameAr, s.nameEn))
            .join(' · '),
      ),
      if (booking.vehicle case final vehicle?)
        Text(
          vehicle.title(context),
          style: Theme.of(context).textTheme.bodySmall,
        ),
    ],
  );
}

class BookingScreen extends ConsumerWidget {
  const BookingScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final booking = ref
        .watch(bookingsProvider)
        .value
        ?.where((b) => b.id == id)
        .firstOrNull;
    return PageFrame(
      title: booking == null
          ? l10n.bookings
          : l10n.bookingNumber(booking.bookingNumber),
      maxWidth: 640,
      onRefresh: () => ref.refresh(bookingsProvider.future),
      children: [
        AccountOnly(
          child: AsyncView(
            value: ref.watch(bookingsProvider),
            onRetry: () => ref.invalidate(bookingsProvider),
            builder: (_) =>
                booking == null ? const NothingHere() : _Details(booking),
          ),
        ),
      ],
    );
  }
}

class _Details extends ConsumerWidget {
  const _Details(this.booking);

  final Booking booking;

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final shared = SharedL10n.of(context);
    final settings = ref.watch(bookingSettingsProvider).value;
    final open =
        booking.status == BookingStatus.pending ||
        booking.status == BookingStatus.confirmed;
    final canCancel =
        open &&
        settings != null &&
        DateTime.now().isBefore(
          booking.startsAt.subtract(
            Duration(minutes: settings.cancelCutoffMinutes),
          ),
        );
    final estimate = booking.services.fold(
      0,
      (sum, s) => sum + (booking.useReward && s.countsForLoyalty ? 0 : s.price),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        const PushCard(),
        PaddedCard(
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: BookingStatusChip(booking.status),
            ),
            const SizedBox(height: Spacing.sm),
            Text(
              context.formatDateTime(booking.startsAt),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            if (booking.vehicle case final vehicle?)
              Text('${vehicle.title(context)} · ${vehicle.plateNumber}'),
            if (booking.cancelReason case final reason? when reason.isNotEmpty)
              InfoRow(label: l10n.reason, value: reason),
          ],
        ),
        PaddedCard(
          children: [
            for (final service in booking.services)
              InfoRow(
                label: context.pick(service.nameAr, service.nameEn),
                value: servicePrice(
                  context,
                  service.price,
                  service.priceIsStarting,
                ),
              ),
            if (booking.useReward)
              InfoRow(label: l10n.freeOilChange, value: shared.free),
            const Divider(height: Spacing.lg),
            InfoRow(
              label: l10n.estimatedTotal,
              value: context.money(estimate),
              emphasized: true,
            ),
          ],
        ),
        if (booking.customerNote case final note?) Text(note),
        PaddedCard(
          children: [
            Text(l10n.track, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: Spacing.sm),
            Timeline(
              events: [
                for (final event in booking.history)
                  (
                    label: shared.bookingStatus(event.status.wireValue),
                    at: event.createdAt,
                    note: null,
                  ),
              ],
            ),
          ],
        ),
        const WhatsAppButton(),
        if (open && settings != null)
          Text(
            l10n.cancelUntil(shared.minutes(settings.cancelCutoffMinutes)),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        if (canCancel)
          ActionButton(
            label: l10n.cancelBooking,
            style: ActionStyle.destructive,
            onPressed: () => _cancel(context, ref),
          ),
      ],
    );
  }
}
