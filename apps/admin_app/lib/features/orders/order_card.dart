import 'package:design_system/design_system.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import 'order_actions.dart';

class OrderCard extends StatelessWidget {
  const OrderCard(this.order, {super.key});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    return PaddedCard(
      onTap: () => context.go(Routes.order(order.id)),
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: Spacing.sm,
          runSpacing: Spacing.xs,
          children: [
            Text(
              l10n.orderNumber(order.orderNumber),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            OrderStatusChip(order.status),
          ],
        ),
        Text(order.customerName ?? l10n.deletedCustomer),
        Text(
          '${context.formatDateTime(order.createdAt)} · '
          '${SharedL10n.of(context).fulfillment(order.fulfillment.wireValue)}',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        Text(
          context.money(order.total),
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: Spacing.sm),
        OrderButtons(order),
      ],
    );
  }
}
