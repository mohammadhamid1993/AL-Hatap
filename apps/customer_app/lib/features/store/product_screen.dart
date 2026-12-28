import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/comments.dart';
import '../../widgets/common.dart';
import '../../widgets/countdown.dart';
import 'store_screen.dart';

class ProductScreen extends ConsumerStatefulWidget {
  const ProductScreen({required this.id, super.key});

  final String id;

  @override
  ConsumerState<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends ConsumerState<ProductScreen> {
  int _quantity = 1;

  void _add() {
    ref.read(cartProvider.notifier).add(widget.id, _quantity);
    final l10n = CustomerL10n.of(context);
    final router = GoRouter.of(context);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(l10n.addedToCart),
          persist: false,
          action: SnackBarAction(
            label: l10n.cart,
            onPressed: () => router.go(Routes.cart),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final loaded = ref.watch(productProvider(widget.id));
    final product = loaded.value;
    return PageFrame(
      title: product == null
          ? l10n.store
          : context.pick(product.nameAr, product.nameEn),
      maxWidth: 720,
      actions: const [CartButton()],
      hero: product == null
          ? null
          : Stack(
              fit: StackFit.expand,
              children: [
                Gallery(images: product.images, icon: Icons.sell_outlined),
                PositionedDirectional(
                  top: Spacing.sm,
                  start: Spacing.sm,
                  child: LikeButton.product(product.id),
                ),
              ],
            ),
      bottom: product == null
          ? null
          : Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: Spacing.sm,
              children: [
                QuantityStepper(
                  value: _quantity,
                  onChanged: (value) => setState(() => _quantity = value),
                  decreaseLabel: l10n.decrease,
                  increaseLabel: l10n.increase,
                ),
                FilledButton.icon(
                  onPressed: _add,
                  icon: const Icon(Icons.add_shopping_cart),
                  label: Text(l10n.addToCart),
                ),
              ],
            ),
      children: [
        if (loaded.hasValue && product == null)
          const NothingHere()
        else
          AsyncView(
            value: loaded,
            onRetry: () => ref.invalidate(productProvider(widget.id)),
            builder: (product) => _Details(product!),
          ),
      ],
    );
  }
}

class _Details extends StatelessWidget {
  const _Details(this.product);

  final Product product;

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final theme = Theme.of(context);
    final colors = StatusColors.of(context);
    final description = context.pick(
      product.descriptionAr,
      product.descriptionEn,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        Text(
          context.pick(product.nameAr, product.nameEn),
          style: theme.textTheme.titleLarge,
        ),
        PriceText(
          product.price,
          oldPrice: product.oldPrice,
          style: theme.textTheme.headlineSmall,
        ),
        if (product.discountEndsAt case final endsAt?) Countdown(endsAt),
        Reactions(likes: product.likesCount, comments: product.commentsCount),
        Row(
          spacing: Spacing.sm,
          children: [
            Icon(
              product.isInStock ? Icons.check_circle_outline : Icons.schedule,
              color: product.isInStock ? colors.success : colors.warning,
            ),
            Expanded(
              child: Text(
                product.isInStock ? l10n.available : l10n.availabilityOnOrder,
              ),
            ),
          ],
        ),
        if (description.isNotEmpty) Text(description),
        if (product.specs.isNotEmpty)
          PaddedCard(
            children: [
              Text(l10n.specs, style: theme.textTheme.titleMedium),
              for (final spec in product.specs)
                InfoRow(
                  label: context.pick(spec.labelAr, spec.labelEn),
                  value: context.pick(spec.valueAr, spec.valueEn),
                ),
            ],
          ),
        _Fits(product),
        CommentsSection(
          target: (productId: product.id, serviceId: null),
          count: product.commentsCount,
          isOpen: product.commentsOpen,
        ),
      ],
    );
  }
}

class _Fits extends ConsumerWidget {
  const _Fits(this.product);

  final Product product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    if (product.fitsAllVehicles) {
      return PaddedCard(children: [Text(l10n.fitsAll)]);
    }
    final makes = {
      for (final m in ref.watch(vehicleMakesProvider).value ?? <VehicleMake>[])
        m.id: context.pick(m.nameAr, m.nameEn),
    };
    final models = {
      for (final m
          in ref.watch(vehicleModelsProvider).value ?? <VehicleModel>[])
        m.id: context.pick(m.nameAr, m.nameEn),
    };
    final lines = [
      for (final fit in product.fits)
        if (makes[fit.makeId] case final make?)
          [
            make,
            fit.modelId == null ? l10n.allModels : models[fit.modelId] ?? '',
            if (fit.yearFrom != null || fit.yearTo != null)
              fit.yearFrom == fit.yearTo
                  ? '${fit.yearFrom}'
                  : l10n.yearsRange(
                      '${fit.yearFrom ?? '…'}',
                      '${fit.yearTo ?? '…'}',
                    ),
          ].join(' · '),
    ];
    if (lines.isEmpty) return const SizedBox.shrink();
    return PaddedCard(
      children: [
        Text(l10n.fits, style: Theme.of(context).textTheme.titleMedium),
        for (final line in lines) Text(line),
      ],
    );
  }
}
