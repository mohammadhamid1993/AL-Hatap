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
import '../../widgets/progress_tabs.dart';
import '../reviews/review_card.dart';
import 'booking_actions.dart';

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
          IconButton(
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
                : ProgressTabs(
                    builder: (tab) => [
                      for (final booking in bookings)
                        if (switch (tab) {
                          ProgressTab.all => true,
                          ProgressTab.active => !booking.status.isFinal,
                          ProgressTab.done =>
                            booking.status == BookingStatus.completed,
                        })
                          _BookingCard(booking),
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
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PaddedCard(
      onTap: () => context.go(Routes.booking(booking.id)),
      children: [
        Row(
          spacing: Spacing.md,
          children: [
            Thumbnail(
              booking.services.firstOrNull?.imagePath,
              icon: Icons.car_repair_outlined,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: Spacing.xs,
                children: [
                  Wrap(
                    spacing: Spacing.sm,
                    runSpacing: Spacing.xs,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(
                        '#${booking.bookingNumber}',
                        textDirection: TextDirection.ltr,
                        style: theme.textTheme.titleMedium,
                      ),
                      BookingStatusChip(booking.status),
                    ],
                  ),
                  Text(
                    booking.services
                        .map((s) => context.pick(s.nameAr, s.nameEn))
                        .join(' · '),
                  ),
                  Text(
                    context.formatDateTime(booking.startsAt),
                    style: theme.textTheme.titleSmall,
                  ),
                  if (booking.vehicle case final vehicle?)
                    Text(
                      vehicle.title(context),
                      style: theme.textTheme.bodySmall,
                    ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right),
          ],
        ),
      ],
    );
  }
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

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final shared = SharedL10n.of(context);
    final settings = ref.watch(bookingSettingsProvider).value;
    final open = isOpen(booking);
    final canMove = settings != null && canChange(booking, settings);
    final estimate = booking.services.fold(
      0,
      (sum, s) => sum + (booking.useReward && s.countsForLoyalty ? 0 : s.price),
    );
    final agreed = booking.extras.where(
      (extra) => extra.status == ExtraStatus.accepted,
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
        for (final extra in booking.extras) _ExtraCard(extra),
        if (booking.status == BookingStatus.completed)
          ReviewCard(bookingId: booking.id),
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
            for (final extra in agreed)
              InfoRow(label: extra.name, value: context.money(extra.price)),
            const Divider(height: Spacing.lg),
            InfoRow(
              label: l10n.estimatedTotal,
              value: context.money(
                agreed.fold(estimate, (sum, extra) => sum + extra.price),
              ),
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
        if (booking.status.isFinal)
          FilledButton.icon(
            onPressed: () => context.go(
              Routes.bookAgain([
                for (final service in booking.services) service.serviceId,
              ], booking.vehicle?.id),
            ),
            icon: const Icon(Icons.replay),
            label: Text(l10n.bookAgain),
          ),
        const WhatsAppButton(),
        if (open && settings != null)
          Text(
            l10n.cancelUntil(shared.minutes(settings.cancelCutoffMinutes)),
            style: Theme.of(context).textTheme.bodySmall,
          ),
        if (canMove) ...[
          OutlinedButton.icon(
            onPressed: () => context.go(Routes.bookingTime(booking.id)),
            icon: const Icon(Icons.edit_calendar_outlined),
            label: Text(l10n.changeTime),
          ),
          ActionButton(
            label: l10n.cancelBooking,
            style: ActionStyle.destructive,
            onPressed: () => cancelBooking(context, ref, booking),
          ),
        ],
      ],
    );
  }
}

/// More work the centre found, with its price. The customer decides.
class _ExtraCard extends ConsumerWidget {
  const _ExtraCard(this.extra);

  final BookingExtra extra;

  Future<void> _answer(WidgetRef ref, {required bool accept}) async {
    try {
      await ref
          .read(bookingRepositoryProvider)
          .answerExtra(extra.id, accept: accept);
    } finally {
      ref.invalidate(bookingsProvider);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final text = Theme.of(context).textTheme;
    final colors = StatusColors.of(context);
    final waiting = extra.status == ExtraStatus.waiting;
    return PaddedCard(
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: Spacing.sm,
          children: [
            Text(l10n.extraTitle, style: text.titleMedium),
            StatusChip(
              label: l10n.extraStatus(extra.status.name),
              color: switch (extra.status) {
                ExtraStatus.waiting => colors.warning,
                ExtraStatus.accepted => colors.success,
                _ => Theme.of(context).colorScheme.onSurfaceVariant,
              },
            ),
          ],
        ),
        InfoRow(
          label: extra.name,
          value: context.money(extra.price),
          emphasized: waiting,
        ),
        if (extra.note case final note?) Text(note),
        if (waiting) ...[
          Text(l10n.extraMessage),
          const SizedBox(height: Spacing.sm),
          Wrap(
            spacing: Spacing.sm,
            runSpacing: Spacing.sm,
            children: [
              ActionButton(
                label: l10n.extraAccept,
                icon: Icons.check,
                onPressed: () => _answer(ref, accept: true),
              ),
              ActionButton(
                label: l10n.extraDecline,
                style: ActionStyle.outlined,
                onPressed: () => _answer(ref, accept: false),
              ),
            ],
          ),
        ],
      ],
    );
  }
}
