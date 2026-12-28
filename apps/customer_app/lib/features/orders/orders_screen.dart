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

class OrdersScreen extends ConsumerWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    return PageFrame(
      title: l10n.orders,
      maxWidth: 720,
      onRefresh: () => ref.refresh(ordersProvider.future),
      children: [
        AccountOnly(
          child: AsyncView(
            value: ref.watch(ordersProvider),
            onRetry: () => ref.invalidate(ordersProvider),
            builder: (orders) => orders.isEmpty
                ? EmptyState(
                    icon: Icons.receipt_long_outlined,
                    title: l10n.ordersEmptyTitle,
                    message: l10n.ordersEmptyMessage,
                    action: FilledButton(
                      onPressed: () => context.go(Routes.store),
                      child: Text(l10n.openStore),
                    ),
                  )
                : ProgressTabs(
                    builder: (tab) => [
                      for (final order in orders)
                        if (switch (tab) {
                          ProgressTab.all => true,
                          ProgressTab.active => !order.status.isFinal,
                          ProgressTab.done =>
                            order.status == OrderStatus.completed,
                        })
                          _OrderCard(order),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard(this.order);

  final Order order;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final first = order.items.firstOrNull;
    return PaddedCard(
      onTap: () => context.go(Routes.order(order.id)),
      children: [
        Row(
          spacing: Spacing.md,
          children: [
            Thumbnail(first?.imagePath, icon: Icons.shopping_bag_outlined),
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
                        '#${order.orderNumber}',
                        textDirection: TextDirection.ltr,
                        style: theme.textTheme.titleMedium,
                      ),
                      OrderStatusChip(order.status),
                    ],
                  ),
                  if (first != null)
                    Text(
                      [
                        context.pick(first.nameAr, first.nameEn),
                        if (order.items.length > 1)
                          CustomerL10n.of(context)
                              .moreItems('${order.items.length - 1}'),
                      ].join(' '),
                    ),
                  Text(
                    context.formatDateTime(order.createdAt),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    context.money(order.total),
                    style: theme.textTheme.titleSmall,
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

class OrderScreen extends ConsumerWidget {
  const OrderScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final order = ref
        .watch(ordersProvider)
        .value
        ?.where((o) => o.id == id)
        .firstOrNull;
    return PageFrame(
      title: order == null ? l10n.orders : l10n.orderNumber(order.orderNumber),
      maxWidth: 640,
      onRefresh: () => ref.refresh(ordersProvider.future),
      children: [
        AccountOnly(
          child: AsyncView(
            value: ref.watch(ordersProvider),
            onRetry: () => ref.invalidate(ordersProvider),
            builder: (_) =>
                order == null ? const NothingHere() : _Details(order),
          ),
        ),
      ],
    );
  }
}

class _Details extends ConsumerWidget {
  const _Details(this.order);

  final Order order;

  Future<void> _cancel(BuildContext context, WidgetRef ref) async {
    final l10n = CustomerL10n.of(context);
    if (!await confirm(
      context,
      title: l10n.cancelOrder,
      message: l10n.cancelOrderMessage,
      action: l10n.cancelOrder,
    )) {
      return;
    }
    try {
      await ref.read(orderRepositoryProvider).cancel(order.id);
    } finally {
      ref.invalidate(ordersProvider);
    }
  }

  String _summary(BuildContext context) {
    final shared = SharedL10n.of(context);
    return [
      '${shared.centerName} — '
          '${CustomerL10n.of(context).orderNumber(order.orderNumber)}',
      for (final item in order.items)
        '${context.pick(item.nameAr, item.nameEn)} × ${item.quantity}: '
            '${context.money(item.lineTotal)}',
      if (order.discount > 0)
        '${shared.discount}: −${context.money(order.discount)}',
      if (order.fulfillment == FulfillmentMethod.delivery)
        '${shared.deliveryFee}: ${context.money(order.deliveryFee)}',
      '${shared.total}: ${context.money(order.total)}',
      shared.orderStatus(order.status.wireValue),
    ].join('\n');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final shared = SharedL10n.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        const PushCard(),
        PaddedCard(
          children: [
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OrderStatusChip(order.status),
            ),
            const SizedBox(height: Spacing.sm),
            Text(context.formatDateTime(order.createdAt)),
            Text(shared.fulfillment(order.fulfillment.wireValue)),
            if (order.delivery?.governorate case final governorate?)
              Text(context.pick(governorate.nameAr, governorate.nameEn)),
            if (order.statusReason case final reason? when reason.isNotEmpty)
              InfoRow(label: l10n.reason, value: reason),
          ],
        ),
        if (order.status == OrderStatus.completed)
          ReviewCard(orderId: order.id),
        OrderSummary(order: order),
        PaddedCard(
          children: [
            Text(l10n.track, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: Spacing.sm),
            Timeline(
              events: [
                for (final event in order.history)
                  (
                    label: shared.orderStatus(event.status.wireValue),
                    at: event.createdAt,
                    note: null,
                  ),
              ],
            ),
          ],
        ),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            FilledButton.icon(
              onPressed: () {
                final cart = ref.read(cartProvider.notifier);
                for (final item in order.items) {
                  cart.add(item.productId, item.quantity);
                }
                context.go(Routes.cart);
              },
              icon: const Icon(Icons.replay),
              label: Text(l10n.reorder),
            ),
            ActionButton(
              label: l10n.share,
              icon: Icons.share_outlined,
              style: ActionStyle.outlined,
              onPressed: () =>
                  ref.read(deviceServicesProvider).share(_summary(context)),
            ),
            WhatsAppButton(message: l10n.orderQuestion(order.orderNumber)),
          ],
        ),
        if (order.status == OrderStatus.pendingConfirmation)
          ActionButton(
            label: l10n.cancelOrder,
            style: ActionStyle.destructive,
            onPressed: () => _cancel(context, ref),
          ),
      ],
    );
  }
}
