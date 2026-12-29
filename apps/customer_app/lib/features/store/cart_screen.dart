import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final lines = ref.watch(cartProvider);
    final products = ref.watch(cartProductsProvider);
    return PageFrame(
      title: l10n.cart,
      maxWidth: 720,
      children: [
        AsyncView(
          value: products,
          // Taking one out leaves the others where they are.
          keepsData: lines.every(
            (line) => products.value?.containsKey(line.productId) ?? false,
          ),
          onRetry: () => ref.invalidate(cartProductsProvider),
          builder: (products) {
            if (lines.isEmpty) {
              return const EmptyCart();
            }
            final complete = lines.every(
              (line) => products.containsKey(line.productId),
            );
            final subtotal = lines.fold(
              0,
              (sum, line) =>
                  sum + (products[line.productId]?.price ?? 0) * line.quantity,
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Spacing.md,
              children: [
                for (final line in lines)
                  _Line(line: line, product: products[line.productId]),
                PaddedCard(
                  children: [
                    InfoRow(
                      label: SharedL10n.of(context).subtotal,
                      value: context.money(subtotal),
                      emphasized: true,
                    ),
                  ],
                ),
                FilledButton(
                  onPressed: complete
                      ? () => context.go(Routes.checkout)
                      : null,
                  child: Text(l10n.checkout),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class EmptyCart extends StatelessWidget {
  const EmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    return EmptyState(
      icon: Icons.shopping_cart_outlined,
      title: l10n.cartEmptyTitle,
      message: l10n.cartEmptyMessage,
      action: FilledButton(
        onPressed: () => context.go(Routes.store),
        child: Text(l10n.openStore),
      ),
    );
  }
}

class _Line extends ConsumerWidget {
  const _Line({required this.line, required this.product});

  final CartLine line;
  final Product? product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final text = Theme.of(context).textTheme;
    final cart = ref.read(cartProvider.notifier);
    final product = this.product;
    return PaddedCard(
      children: [
        Row(
          spacing: Spacing.md,
          children: [
            ClipRRect(
              borderRadius: Radii.control,
              child: SizedBox.square(
                dimension: 64,
                child: CatalogPicture(
                  path: product?.images.firstOrNull?.storagePath,
                  icon: Icons.sell_outlined,
                ),
              ),
            ),
            Expanded(
              child: product == null
                  ? Text(l10n.noLongerSold)
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          context.pick(product.nameAr, product.nameEn),
                          style: text.titleMedium,
                        ),
                        Text(context.money(product.price * line.quantity)),
                      ],
                    ),
            ),
            IconButton(
              onPressed: () => cart.remove(line.productId),
              tooltip: l10n.remove,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
        if (product != null)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: QuantityStepper(
              value: line.quantity,
              onChanged: (value) => cart.setQuantity(line.productId, value),
              decreaseLabel: l10n.decrease,
              increaseLabel: l10n.increase,
            ),
          ),
      ],
    );
  }
}
