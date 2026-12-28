import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class ReviewsScreen extends ConsumerWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: l10n.reviews,
      maxWidth: 720,
      onRefresh: () => ref.refresh(reviewsProvider.future),
      children: [
        AsyncView(
          value: ref.watch(reviewsProvider),
          onRetry: () => ref.invalidate(reviewsProvider),
          builder: (page) => page.items.isEmpty
              ? EmptyState(
                  icon: Icons.star_outline,
                  title: l10n.noReviews,
                  message: l10n.noReviewsMessage,
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Spacing.md,
                  children: [
                    for (final review in page.items) _Review(review),
                    MoreButton(
                      page: page,
                      onMore: () =>
                          ref.read(reviewsProvider.notifier).loadMore(),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class _Review extends StatelessWidget {
  const _Review(this.review);

  final Review review;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final theme = Theme.of(context);
    return PaddedCard(
      onTap: () => context.go(
        review.bookingId == null
            ? Routes.order(review.orderId!)
            : Routes.booking(review.bookingId!),
      ),
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: Spacing.md,
          runSpacing: Spacing.xs,
          children: [
            Text(
              review.customer?.fullName ?? l10n.deletedCustomer,
              style: theme.textTheme.titleMedium,
            ),
            Stars(review.rating, label: l10n.ratingOf('${review.rating}')),
          ],
        ),
        if (review.comment case final comment?) Text(comment),
        const SizedBox(height: Spacing.xs),
        Text(
          '${context.formatDateTime(review.createdAt)} · '
          '${review.bookingId == null ? l10n.openOrder : l10n.openBooking}',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
