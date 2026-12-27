import 'dart:async';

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
import '../../widgets/search_field.dart';

class ProductsScreen extends ConsumerStatefulWidget {
  const ProductsScreen({super.key});

  @override
  ConsumerState<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends ConsumerState<ProductsScreen> {
  String _text = '';
  String? _categoryId;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final categories =
        ref.watch(panelProductCategoriesProvider).value ?? const [];
    final products = panelProductsProvider((
      text: _text,
      categoryId: _categoryId,
    ));
    return PageFrame(
      title: l10n.products,
      onRefresh: () => ref.refresh(products.future),
      actions: [
        IconButton(
          onPressed: () => context.go(Routes.productCategories),
          tooltip: l10n.categories,
          icon: const Icon(Icons.category_outlined),
        ),
        FilledButton.icon(
          onPressed: () => context.go(Routes.newProduct),
          icon: const Icon(Icons.add),
          label: Text(SharedL10n.of(context).add),
        ),
      ],
      children: [
        SearchField(onChanged: (text) => setState(() => _text = text)),
        if (categories.isNotEmpty) ...[
          const SizedBox(height: Spacing.md),
          Wrap(
            spacing: Spacing.sm,
            runSpacing: Spacing.sm,
            children: [
              for (final (id, name) in [
                (null, l10n.all),
                for (final c in categories)
                  (c.id, context.pick(c.nameAr, c.nameEn)),
              ])
                ChoiceChip(
                  label: Text(name),
                  selected: id == _categoryId,
                  onSelected: (_) => setState(() => _categoryId = id),
                ),
            ],
          ),
        ],
        const SizedBox(height: Spacing.md),
        AsyncView(
          value: ref.watch(products),
          onRetry: () => ref.invalidate(products),
          builder: (page) => page.items.isEmpty
              ? EmptyState(
                  icon: Icons.sell_outlined,
                  title: l10n.noProducts,
                  message: l10n.noProductsMessage,
                )
              : Column(
                  children: [
                    ResponsiveGrid(
                      minItemWidth: 300,
                      children: [
                        for (final product in page.items)
                          CatalogTile(
                            onTap: () => context.go(Routes.product(product.id)),
                            imagePath: product.images.firstOrNull?.storagePath,
                            title: context.pick(product.nameAr, product.nameEn),
                            subtitle: context.money(product.price),
                            isHidden: !product.isActive,
                            trailing: product.isFeatured
                                ? Icon(
                                    Icons.star,
                                    semanticLabel: l10n.featured,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .secondary,
                                  )
                                : null,
                          ),
                      ],
                    ),
                    MoreButton(
                      page: page,
                      onMore: () => ref.read(products.notifier).loadMore(),
                    ),
                  ],
                ),
        ),
      ],
    );
  }
}

class ProductCategoriesScreen extends ConsumerWidget {
  const ProductCategoriesScreen({super.key});

  Future<void> _edit(
    BuildContext context,
    WidgetRef ref, [
    ProductCategory? category,
  ]) async {
    final l10n = AdminL10n.of(context);
    final nameAr = TextEditingController(text: category?.nameAr);
    final nameEn = TextEditingController(text: category?.nameEn);
    var isActive = category?.isActive ?? true;
    final saved = await showFormDialog(
      context,
      title: l10n.category,
      fields: (_, setState) => [
        AppTextField(controller: nameAr, label: l10n.nameAr, required: true),
        AppTextField(controller: nameEn, label: l10n.nameEn, ltr: true),
        Toggle(
          label: l10n.visible,
          value: isActive,
          onChanged: (value) => setState(() => isActive = value),
        ),
      ],
      onSave: () => ref
          .read(panelCatalogRepositoryProvider)
          .saveProductCategory(
            id: category?.id,
            nameAr: nameAr.text.trim(),
            nameEn: optionalText(nameEn),
            isActive: isActive,
          ),
    );
    if (saved) ref.invalidate(panelProductCategoriesProvider);
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    ProductCategory category,
  ) async {
    if (!await confirm(
      context,
      title: context.pick(category.nameAr, category.nameEn),
      message: AdminL10n.of(context).deleteForever,
      action: SharedL10n.of(context).delete,
    )) {
      return;
    }
    if (!context.mounted) return;
    await runAction(context, () async {
      await ref
          .read(panelCatalogRepositoryProvider)
          .deleteProductCategory(category.id);
      ref.invalidate(panelProductCategoriesProvider);
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    return PageFrame(
      title: l10n.categories,
      maxWidth: 640,
      actions: [
        FilledButton.icon(
          onPressed: () => _edit(context, ref),
          icon: const Icon(Icons.add),
          label: Text(shared.add),
        ),
      ],
      children: [
        AsyncView(
          value: ref.watch(panelProductCategoriesProvider),
          onRetry: () => ref.invalidate(panelProductCategoriesProvider),
          builder: (categories) => categories.isEmpty
              ? Text(l10n.noCategories)
              : Card(
                  child: Column(
                    children: [
                      for (final category in categories)
                        ListTile(
                          title: Text(
                            context.pick(category.nameAr, category.nameEn),
                          ),
                          subtitle: category.isActive
                              ? null
                              : Text(l10n.hidden),
                          onTap: () => _edit(context, ref, category),
                          trailing: IconButton(
                            onPressed: () =>
                                unawaited(_delete(context, ref, category)),
                            tooltip: shared.delete,
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}
