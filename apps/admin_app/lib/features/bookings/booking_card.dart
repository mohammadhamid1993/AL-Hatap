import 'package:design_system/design_system.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import 'booking_actions.dart';

class BookingCard extends StatelessWidget {
  const BookingCard(
    this.booking, {
    this.timeOnly = false,
    this.showsButtons = true,
    super.key,
  });

  final Booking booking;

  /// When the day is already clear from around it.
  final bool timeOnly;
  final bool showsButtons;

  @override
  Widget build(BuildContext context) => PaddedCard(
    onTap: () => context.go(Routes.booking(booking.id)),
    children: [
      Wrap(
        alignment: WrapAlignment.spaceBetween,
        spacing: Spacing.sm,
        runSpacing: Spacing.xs,
        children: [
          Text(
            timeOnly
                ? context.formatTime(booking.startsAt)
                : context.formatDateTime(booking.startsAt),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          BookingStatusChip(booking.status),
        ],
      ),
      Text(booking.customer?.fullName ?? AdminL10n.of(context).deletedCustomer),
      Text(
        booking.services
            .map((s) => context.pick(s.nameAr, s.nameEn))
            .join(' · '),
        style: Theme.of(context).textTheme.bodySmall,
      ),
      if (booking.vehicle case final vehicle?)
        Text(
          '${vehicle.title(context)} · ${vehicle.plateNumber}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      if (booking.extras.any((e) => e.status == ExtraStatus.waiting))
        Text(
          AdminL10n.of(context).extraWaiting,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      if (showsButtons) ...[
        const SizedBox(height: Spacing.sm),
        BookingButtons(booking),
      ],
    ],
  );
}
