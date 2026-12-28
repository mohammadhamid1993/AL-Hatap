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
import '../bookings/booking_screen.dart' show CustomerCard;
import 'order_card.dart';

class OrdersScreen extends ConsumerStatefulWidget {
  const OrdersScreen({super.key});

  @override
  ConsumerState<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends ConsumerState<OrdersScreen> {
  OrderFilter _filter = OrderFilter.waiting;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final orders = ordersProvider(_filter);
    return PageFrame(
      title: l10n.orders,
      onRefresh: () => ref.refresh(orders.future),
      children: [
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            for (final filter in OrderFilter.values)
              ChoiceChip(
                label: Text(switch (filter) {
                  OrderFilter.waiting => l10n.waiting,
                  OrderFilter.active => l10n.active,
                  OrderFilter.ended => l10n.ended,
                  OrderFilter.all => l10n.all,
                }),
                selected: filter == _filter,
                onSelected: (_) => setState(() => _filter = filter),
              ),
          ],
        ),
        const SizedBox(height: Spacing.md),
        AsyncView(
          value: ref.watch(orders),
          onRetry: () => ref.invalidate(orders),
          builder: (page) => page.items.isEmpty
              ? EmptyState(
                  icon: Icons.receipt_long_outlined,
                  title: l10n.noOrders,
                  message: l10n.noOrdersMessage,
                )
              : Column(
                  children: [
                    ResponsiveGrid(
                      minItemWidth: 300,
                      children: [
                        for (final order in page.items) OrderCard(order),
                      ],
                    ),
                    MoreButton(
                      page: page,
                      onMore: () => ref.read(orders.notifier).loadMore(),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class OrderScreen extends ConsumerWidget {
  const OrderScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final order = ref.watch(orderProvider(id));
    return PageFrame(
      title: switch (order.value) {
        final o? => l10n.orderNumber(o.orderNumber),
        null => l10n.orders,
      },
      maxWidth: 720,
      onRefresh: () => ref.refresh(orderProvider(id).future),
      actions: [
        if (order.value != null)
          IconButton(
            onPressed: () => context.go(Routes.invoice(id)),
            tooltip: l10n.invoice,
            icon: const Icon(Icons.print_outlined),
          ),
      ],
      children: [
        if (order.hasValue && order.value == null)
          const NothingHere()
        else
          AsyncView(
            value: order,
            onRetry: () => ref.invalidate(orderProvider(id)),
            builder: (order) => _Details(order!),
          ),
      ],
    );
  }
}

class _Details extends ConsumerWidget {
  const _Details(this.order);

  final Order order;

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
    final shared = SharedL10n.of(context);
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        PaddedCard(
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OrderStatusChip(order.status),
            ),
            const SizedBox(height: Spacing.sm),
            Text(context.formatDateTime(order.createdAt)),
            Text(shared.fulfillment(order.fulfillment.wireValue)),
            if (order.customerNote case final note?)
              InfoRow(label: l10n.customerNote, value: note),
            if (order.statusReason case final reason?)
              InfoRow(label: l10n.reason, value: reason),
          ],
        ),
        CustomerCard(
          profileId: order.customerPhone == null ? null : order.profileId,
          name: order.customerName,
          phone: order.customerPhone,
          message: l10n.orderMessage(
            '${order.orderNumber}',
            context.money(order.total),
            shared.orderStatus(order.status.wireValue),
          ),
        ),
        if (order.fulfillment == FulfillmentMethod.delivery)
          _DeliveryCard(order.delivery),
        ReviewOf(orderId: order.id),
        OrderSummary(order: order),
        if (next != null)
          Wrap(
            spacing: Spacing.sm,
            runSpacing: Spacing.sm,
            children: [
              ActionButton(
                label: next.$2,
                onPressed: () => _set(context, ref, next.$1),
              ),
              if (waiting && order.fulfillment == FulfillmentMethod.delivery)
                OutlinedButton(
                  onPressed: () => _editFee(context, ref),
                  child: Text(l10n.editDeliveryFee),
                ),
              OutlinedButton(
                onPressed: () => askReason(
                  context,
                  title: waiting ? l10n.rejectOrder : l10n.cancelOrder,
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
          ),
        PaddedCard(
          children: [
            Text(l10n.history, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: Spacing.sm),
            Timeline(
              events: [
                for (final event in order.history)
                  (
                    label: shared.orderStatus(event.status.wireValue),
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

class _DeliveryCard extends ConsumerWidget {
  const _DeliveryCard(this.delivery);

  /// Null once the server removed it.
  final OrderDelivery? delivery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final delivery = this.delivery;
    if (delivery == null) {
      return PaddedCard(children: [Text(l10n.locationRemoved)]);
    }
    return PaddedCard(
      children: [
        if (delivery.governorate case final governorate?)
          Text(context.pick(governorate.nameAr, governorate.nameEn)),
        if (delivery.notes case final notes? when notes.isNotEmpty) Text(notes),
        const SizedBox(height: Spacing.sm),
        OutlinedButton.icon(
          onPressed: () => openLink(
            context,
            ref,
            Uri.https('www.google.com', '/maps/search/', {
              'api': '1',
              'query': '${delivery.latitude},${delivery.longitude}',
            }),
          ),
          icon: const Icon(Icons.map_outlined),
          label: Text(l10n.openMap),
        ),
      ],
    );
  }
}
