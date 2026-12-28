import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';

/// Asks what the customer thought of a finished booking or order, or shows
/// what they said.
class ReviewCard extends ConsumerStatefulWidget {
  const ReviewCard({this.bookingId, this.orderId, super.key});

  final String? bookingId;
  final String? orderId;

  @override
  ConsumerState<ReviewCard> createState() => _ReviewCardState();
}

class _ReviewCardState extends ConsumerState<ReviewCard> {
  final _comment = TextEditingController();
  int _rating = 0;

  @override
  void dispose() {
    _comment.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    try {
      await ref
          .read(customerRepositoryProvider)
          .submitReview(
            rating: _rating,
            comment: _comment.text.trim(),
            bookingId: widget.bookingId,
            orderId: widget.orderId,
          );
    } finally {
      ref.invalidate(reviewsProvider);
    }
  }

  @override
  Widget build(BuildContext context) {
    final reviews = ref.watch(reviewsProvider).value;
    if (reviews == null) return const SizedBox.shrink();
    final l10n = CustomerL10n.of(context);
    final text = Theme.of(context).textTheme;
    final given = reviews
        .where(
          (r) => widget.bookingId == null
              ? r.orderId == widget.orderId
              : r.bookingId == widget.bookingId,
        )
        .firstOrNull;
    if (given != null) {
      return PaddedCard(
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(l10n.yourReview, style: text.titleMedium),
              Stars(given.rating, label: l10n.stars('${given.rating}')),
            ],
          ),
          if (given.comment case final comment?) Text(comment),
        ],
      );
    }
    return PaddedCard(
      children: [
        Text(
          widget.bookingId == null ? l10n.rateOrder : l10n.rateBooking,
          textAlign: TextAlign.center,
          style: text.titleLarge,
        ),
        Text(l10n.rateMessage, textAlign: TextAlign.center),
        const SizedBox(height: Spacing.sm),
        Wrap(
          alignment: WrapAlignment.center,
          children: [
            for (var i = 1; i <= 5; i++)
              IconButton(
                onPressed: () => setState(() => _rating = i),
                tooltip: l10n.stars('$i'),
                isSelected: i == _rating,
                iconSize: 36,
                icon: Icon(
                  i <= _rating
                      ? Icons.star_rounded
                      : Icons.star_outline_rounded,
                  color: i <= _rating
                      ? BrandColors.amber
                      : Theme.of(context).colorScheme.outline,
                ),
              ),
          ],
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          alignment: Alignment.topCenter,
          child: _rating == 0
              ? const SizedBox(width: double.infinity)
              : Padding(
                  padding: const EdgeInsets.only(top: Spacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: Spacing.md,
                    children: [
                      AppTextField(
                        controller: _comment,
                        label: l10n.rateComment,
                        maxLength: 500,
                        maxLines: 3,
                      ),
                      ActionButton(
                        label: l10n.rateSend,
                        success: l10n.rateThanks,
                        onPressed: _send,
                      ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

/// On the home page: the latest finished visit or order still without a review.
class ReviewReminder extends ConsumerWidget {
  const ReviewReminder({super.key});

  static const _recent = Duration(days: 14);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reviews = ref.watch(reviewsProvider).value;
    final bookings = ref.watch(bookingsProvider).value ?? const [];
    final orders = ref.watch(ordersProvider).value ?? const [];
    if (reviews == null) return const SizedBox.shrink();
    final done = {for (final r in reviews) r.bookingId ?? r.orderId};
    bool isDue(String id, DateTime? at) =>
        !done.contains(id) &&
        at != null &&
        DateTime.now().difference(at) < _recent;

    final waiting = [
      for (final booking in bookings)
        if (booking.status == BookingStatus.completed)
          if (booking.history.lastOrNull?.createdAt case final at
              when isDue(booking.id, at))
            (at!, true, booking.id),
      for (final order in orders)
        if (order.status == OrderStatus.completed)
          if (order.history.lastOrNull?.createdAt case final at
              when isDue(order.id, at))
            (at!, false, order.id),
    ]..sort((a, b) => b.$1.compareTo(a.$1));
    if (waiting.isEmpty) return const SizedBox.shrink();
    final (_, isBooking, id) = waiting.first;
    final l10n = CustomerL10n.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: Spacing.md),
      child: Card(
        child: ListTile(
          leading: const Icon(Icons.star_rounded, color: BrandColors.amber),
          title: Text(isBooking ? l10n.rateBooking : l10n.rateOrder),
          subtitle: Text(l10n.rateNow),
          trailing: const Icon(Icons.chevron_right),
          onTap: () =>
              context.go(isBooking ? Routes.booking(id) : Routes.order(id)),
        ),
      ),
    );
  }
}
