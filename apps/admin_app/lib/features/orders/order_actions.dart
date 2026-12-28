import 'package:core/core.dart';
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

/// The next step of an order and the way out of it.
class OrderButtons extends ConsumerWidget {
  const OrderButtons(this.order, {this.canEditFee = false, super.key});

  final Order order;
  final bool canEditFee;

  void _changed(WidgetRef ref) => ref
    ..invalidate(orderProvider(order.id))
    ..invalidate(ordersProvider)
    ..invalidate(inventoryProvider)
    ..invalidate(dashboardProvider);

  Future<void> _set(
    BuildContext context,
    WidgetRef ref,
    OrderStatus status, {
    String? reason,
  }) async {
    try {
      await ref
          .read(operationsRepositoryProvider)
          .setOrderStatus(order.id, status, reason: reason);
    } on RejectedFailure catch (failure) {
      if (failure.code != 'insufficient_stock' || !context.mounted) rethrow;
      await _showMissing(context, failure.detail);
    } finally {
      _changed(ref);
    }
  }

  Future<void> _showMissing(BuildContext context, Object? detail) {
    final l10n = AdminL10n.of(context);
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.notEnoughStock),
        scrollable: true,
        content: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.notEnoughStockMessage),
            const SizedBox(height: Spacing.sm),
            if (detail is List)
              for (final line in detail.whereType<Map<String, dynamic>>())
                InfoRow(
                  label: '${line['name_ar']}',
                  value: l10n.neededOfAvailable(
                    '${line['needed']}',
                    '${line['available']}',
                  ),
                ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(SharedL10n.of(context).close),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              context.go(Routes.inventory);
            },
            child: Text(l10n.inventory),
          ),
        ],
      ),
    );
  }

  Future<void> _editFee(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final fee = TextEditingController(text: '${order.deliveryFee}');
    return showFormDialog(
      context,
      title: l10n.editDeliveryFee,
      fields: (_, _) => [
        NumberField(controller: fee, label: SharedL10n.of(context).deliveryFee),
      ],
      onSave: () async {
        try {
          await ref
              .read(operationsRepositoryProvider)
              .setDeliveryFee(order.id, int.parse(fee.text));
        } finally {
          _changed(ref);
        }
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final waiting = order.status == OrderStatus.pendingConfirmation;
    final next = switch (order.status) {
      OrderStatus.pendingConfirmation => (
        OrderStatus.preparing,
        l10n.confirmOrder,
      ),
      OrderStatus.preparing =>
        order.fulfillment == FulfillmentMethod.pickup
            ? (OrderStatus.readyForPickup, l10n.markReady)
            : (OrderStatus.outForDelivery, l10n.markOut),
      OrderStatus.readyForPickup ||
      OrderStatus.outForDelivery => (OrderStatus.completed, l10n.markCompleted),
      _ => null,
    };
    if (next == null || !ref.may(StaffArea.orders)) {
      return const SizedBox.shrink();
    }
    return Wrap(
      spacing: Spacing.sm,
      runSpacing: Spacing.sm,
      children: [
        ActionButton(
          label: next.$2,
          icon: waiting ? Icons.check : null,
          onPressed: () => _set(context, ref, next.$1),
        ),
        if (canEditFee &&
            waiting &&
            order.fulfillment == FulfillmentMethod.delivery)
          OutlinedButton(
            onPressed: () => _editFee(context, ref),
            child: Text(l10n.editDeliveryFee),
          ),
        OutlinedButton(
          onPressed: () => askReason(
            context,
            title: waiting ? l10n.rejectOrder : l10n.cancelOrder,
            suggestions: [
              l10n.reasonStock,
              l10n.reasonArea,
              l10n.reasonNoAnswer,
            ],
            onSubmit: (reason) => _set(
              context,
              ref,
              waiting ? OrderStatus.rejected : OrderStatus.cancelled,
              reason: reason,
            ),
          ),
          child: Text(waiting ? l10n.rejectOrder : l10n.cancelOrder),
        ),
      ],
    );
  }
}
