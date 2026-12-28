import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    return PageFrame(
      title: l10n.favorites,
      onRefresh: () async {
        ref.invalidate(favoritesProvider);
        await ref.read(favoriteProductsProvider.future);
      },
      children: [
        AccountOnly(
          child: AsyncView(
            value: ref.watch(favoriteProductsProvider),
            onRetry: () => ref.invalidate(favoritesProvider),
            builder: (products) => products.isEmpty
                ? EmptyState(
                    icon: Icons.favorite_border,
                    title: l10n.favoritesEmptyTitle,
                    message: l10n.favoritesEmptyMessage,
                    action: FilledButton(
                      onPressed: () => context.go(Routes.store),
                      child: Text(l10n.openStore),
                    ),
                  )
                : ResponsiveGrid(
                    minItemWidth: 160,
                    children: [
                      for (final product in products) ProductCard(product),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
