import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';

import '../l10n/shared_l10n.dart';
import 'formatting.dart';

class BookingStatusChip extends StatelessWidget {
  const BookingStatusChip(this.status, {super.key});

  final BookingStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = StatusColors.of(context);
    return StatusChip(
      label: SharedL10n.of(context).bookingStatus(status.wireValue),
      color: switch (status) {
        BookingStatus.pending => colors.warning,
        BookingStatus.confirmed || BookingStatus.inProgress => colors.info,
        BookingStatus.completed => colors.success,
        BookingStatus.cancelled => Theme.of(context).colorScheme.error,
      },
    );
  }
}

class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip(this.status, {super.key});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final colors = StatusColors.of(context);
    return StatusChip(
      label: SharedL10n.of(context).orderStatus(status.wireValue),
      color: switch (status) {
        OrderStatus.pendingConfirmation => colors.warning,
        OrderStatus.preparing ||
        OrderStatus.readyForPickup ||
        OrderStatus.outForDelivery => colors.info,
        OrderStatus.completed => colors.success,
        OrderStatus.rejected ||
        OrderStatus.cancelled => Theme.of(context).colorScheme.error,
      },
    );
  }
}

/// What happened to a booking or order and when, oldest first.
class Timeline extends StatelessWidget {
  const Timeline({required this.events, super.key});

  final List<({String label, DateTime at, String? note})> events;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      children: [
        for (final (index, event) in events.indexed)
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Spacing.md,
              children: [
                Column(
                  children: [
                    const SizedBox(height: Spacing.xs),
                    Icon(
                      index == events.length - 1
                          ? Icons.radio_button_checked
                          : Icons.circle,
                      size: 14,
                      color: index == events.length - 1
                          ? theme.colorScheme.secondary
                          : theme.colorScheme.outline,
                    ),
                    if (index < events.length - 1)
                      Expanded(
                        child: VerticalDivider(
                          width: 14,
                          color: theme.colorScheme.outline,
                        ),
                      ),
                  ],
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: Spacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(event.label, style: theme.textTheme.titleSmall),
                        Text(
                          context.formatDateTime(event.at),
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                        if (event.note case final note? when note.isNotEmpty)
                          Text(note, style: theme.textTheme.bodyMedium),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

/// Lines and totals of an order, for the customer and the panel.
class OrderSummary extends StatelessWidget {
  const OrderSummary({required this.order, super.key});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final l10n = SharedL10n.of(context);
    return PaddedCard(
      children: [
        for (final item in order.items)
          InfoRow(
            label:
                '${context.pick(item.nameAr, item.nameEn)} × ${item.quantity}',
            value: context.money(item.lineTotal),
          ),
        const Divider(height: Spacing.lg),
        InfoRow(label: l10n.subtotal, value: context.money(order.subtotal)),
        if (order.discount > 0)
          InfoRow(
            label: l10n.discountWithCode(order.couponCode ?? ''),
            value: '−${context.money(order.discount)}',
          ),
        if (order.fulfillment == FulfillmentMethod.delivery)
          InfoRow(
            label: l10n.deliveryFee,
            value: context.money(order.deliveryFee),
          ),
        InfoRow(
          label: l10n.total,
          value: context.money(order.total),
          emphasized: true,
        ),
        Text(l10n.payInCash, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

/// A wa.me link to [phone], which is in international form.
Uri whatsAppLink(String phone, [String? text]) => Uri.https(
  'wa.me',
  '/${phone.replaceAll(RegExp(r'\D'), '')}',
  text == null ? null : {'text': text},
);
