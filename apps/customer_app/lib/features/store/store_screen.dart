import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class StoreScreen extends ConsumerStatefulWidget {
  const StoreScreen({super.key});

  @override
  ConsumerState<StoreScreen> createState() => _StoreScreenState();
}

class _StoreScreenState extends ConsumerState<StoreScreen> {
  final _search = TextEditingController();
  Timer? _typing;
  String _text = '';
  String? _categoryId;
  String? _vehicleId;

  @override
  void dispose() {
    _typing?.cancel();
    _search.dispose();
    super.dispose();
  }

  void _onSearch(String text) {
    _typing?.cancel();
    _typing = Timer(const Duration(milliseconds: 400), () {
      if (mounted) setState(() => _text = text);
    });
  }

  /// The one that came to the centre last, or else the first one added.
  Vehicle? _carToFit(List<Vehicle> vehicles) {
    final last = ref.watch(bookingsProvider).value?.firstOrNull?.vehicle?.id;
    return vehicles.where((v) => v.id == last).firstOrNull ??
        vehicles.firstOrNull;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final categories = ref.watch(productCategoriesProvider).value ?? const [];
    // Cars typed by hand cannot be matched with parts.
    final vehicles = [
      for (final vehicle in ref.watch(vehiclesProvider).value ?? <Vehicle>[])
        if (vehicle.makeId != null) vehicle,
    ];
    // Whoever has not asked for anything in particular first sees what was
    // made for their car.
    final mine = _text.isEmpty && _categoryId == null && _vehicleId == null
        ? _carToFit(vehicles)
        : null;
    final fitting = mine == null
        ? const <Product>[]
        : [
            for (final product
                in ref
                        .watch(productListProvider(ProductQuery(vehicle: mine)))
                        .value
                        ?.items ??
                    <Product>[])
              if (!product.fitsAllVehicles) product,
          ];
    final vehicle = vehicles.where((v) => v.id == _vehicleId).firstOrNull;
    final query = ProductQuery(
      text: _text,
      categoryId: _categoryId,
      vehicle: vehicle,
    );
    final list = productListProvider(query);

    return PageFrame(
      title: l10n.store,
      onRefresh: () async {
        ref.invalidate(productCategoriesProvider);
        ref.invalidate(list);
        await ref.read(list.future);
      },
      actions: const [CartButton()],
      children: [
        TextField(
          controller: _search,
          onChanged: _onSearch,
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: l10n.search,
            prefixIcon: const Icon(Icons.search),
          ),
        ),
        const SizedBox(height: Spacing.md),
        if (categories.isNotEmpty)
          Wrap(
            spacing: Spacing.sm,
            runSpacing: Spacing.sm,
            children: [
              for (final (id, name) in [
                (null, l10n.allCategories),
                for (final c in categories)
                  (c.id, context.pick(c.nameAr, c.nameEn)),
              ])
                ChoiceChip(
                  label: Text(name),
                  selected: _categoryId == id,
                  onSelected: (_) => setState(() => _categoryId = id),
                ),
            ],
          ),
        if (vehicles.isNotEmpty) ...[
          const SizedBox(height: Spacing.md),
          DropdownButtonFormField<String?>(
            initialValue: vehicle?.id,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: l10n.forMyCar,
              prefixIcon: const Icon(Icons.directions_car_outlined),
            ),
            items: [
              DropdownMenuItem(child: Text(l10n.anyCar)),
              for (final v in vehicles)
                DropdownMenuItem(
                  value: v.id,
                  child: Text(
                    v.title(context),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
            ],
            onChanged: (id) => setState(() => _vehicleId = id),
          ),
        ],
        if (fitting.isNotEmpty) ...[
          SectionTitle(l10n.fitsYourCar(mine!.title(context))),
          ResponsiveGrid(
            minItemWidth: 160,
            children: [
              for (final product in fitting.take(6)) ProductCard(product),
            ],
          ),
          SectionTitle(l10n.allProducts),
        ] else
          const SizedBox(height: Spacing.lg),
        AsyncView(
          skeleton: SkeletonShape.cards,
          value: ref.watch(list),
          onRetry: () => ref.invalidate(list),
          builder: (page) => page.items.isEmpty
              ? EmptyState(
                  icon: Icons.storefront_outlined,
                  title: l10n.storeEmptyTitle,
                  message: l10n.storeEmptyMessage,
                )
              : Column(
                  spacing: Spacing.lg,
                  children: [
                    ResponsiveGrid(
                      minItemWidth: 160,
                      children: [
                        for (final product in page.items) ProductCard(product),
                      ],
                    ),
                    if (page.hasMore)
                      ActionButton(
                        label: SharedL10n.of(context).loadMore,
                        style: ActionStyle.outlined,
                        onPressed: () => ref.read(list.notifier).loadMore(),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}

class CartButton extends ConsumerWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(cartProvider).length;
    return IconButton(
      onPressed: () => context.go(Routes.cart),
      tooltip: CustomerL10n.of(context).cart,
      icon: Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        child: const Icon(Icons.shopping_cart_outlined),
      ),
    );
  }
}
