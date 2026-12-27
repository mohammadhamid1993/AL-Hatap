import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import '../../widgets/search_field.dart';

class InventoryScreen extends ConsumerStatefulWidget {
  const InventoryScreen({super.key});

  @override
  ConsumerState<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends ConsumerState<InventoryScreen> {
  String _text = '';
  bool _lowOnly = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final wanted = _text.trim().toLowerCase();
    return PageFrame(
      title: l10n.inventory,
      onRefresh: () => ref.refresh(inventoryProvider.future),
      children: [
        const _Outbox(),
        SearchField(onChanged: (text) => setState(() => _text = text)),
        const SizedBox(height: Spacing.sm),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: FilterChip(
            label: Text(l10n.lowStock),
            selected: _lowOnly,
            onSelected: (value) => setState(() => _lowOnly = value),
          ),
        ),
        const SizedBox(height: Spacing.md),
        AsyncView(
          value: ref.watch(inventoryProvider),
          onRetry: () => ref.invalidate(inventoryProvider),
          builder: (all) {
            final items = [
              for (final item in all)
                if ((!_lowOnly || item.isLow) &&
                    '${item.product.nameAr} ${item.product.nameEn ?? ''}'
                        .toLowerCase()
                        .contains(wanted))
                  item,
            ];
            return items.isEmpty
                ? EmptyState(
                    icon: Icons.inventory_2_outlined,
                    title: l10n.noProducts,
                    message: _lowOnly
                        ? l10n.noLowStock
                        : l10n.noProductsMessage,
                  )
                : ResponsiveGrid(
                    minItemWidth: 300,
                    children: [
                      for (final item in items)
                        CatalogTile(
                          onTap: () => context.go(Routes.stock(item.productId)),
                          imagePath:
                              item.product.images.firstOrNull?.storagePath,
                          title: context.pick(
                            item.product.nameAr,
                            item.product.nameEn,
                          ),
                          subtitle: l10n.quantityIs(item.quantity),
                          isHidden: !item.product.isActive,
                          trailing: item.isLow
                              ? StatusChip(
                                  label: l10n.low,
                                  color: StatusColors.of(context).warning,
                                )
                              : null,
                        ),
                    ],
                  );
          },
        ),
      ],
    );
  }
}

/// Changes made offline: waiting, or refused and needing a decision.
class _Outbox extends ConsumerWidget {
  const _Outbox();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final changes = ref.watch(outboxProvider);
    if (changes.isEmpty) return const SizedBox.shrink();
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.md),
      child: PaddedCard(
        children: [
          Text(
            l10n.pendingChanges,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          for (final change in changes)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text('${change.productName}: ${signed(change.delta)}'),
              subtitle: Text(
                change.refusal == null
                    ? l10n.waitingToSend
                    : shared.serverError(change.refusal!),
              ),
              trailing: IconButton(
                onPressed: () =>
                    ref.read(outboxProvider.notifier).discard(change),
                tooltip: l10n.discard,
                icon: const Icon(Icons.close),
              ),
            ),
          if (changes.any((change) => change.refusal == null))
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: ActionButton(
                label: l10n.sendNow,
                style: ActionStyle.outlined,
                onPressed: () => ref.read(outboxProvider.notifier).send(),
              ),
            ),
        ],
      ),
    );
  }
}

/// Kept left-to-right so the sign stays before the number.
String signed(int delta) => '\u2066${delta > 0 ? '+' : ''}$delta\u2069';

class StockScreen extends ConsumerWidget {
  const StockScreen({required this.productId, super.key});

  final String productId;

  Future<void> _change(
    BuildContext context,
    WidgetRef ref,
    InventoryItem item, {
    required bool add,
  }) async {
    final l10n = AdminL10n.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final requestId = RequestId();
    final quantity = TextEditingController();
    final note = TextEditingController();
    var applied = true;
    final saved = await showFormDialog(
      context,
      title: add ? l10n.addStock : l10n.removeStock,
      fields: (_, _) => [
        NumberField(
          controller: quantity,
          label: l10n.quantity,
          min: 1,
          max: 100000,
        ),
        AppTextField(
          controller: note,
          label: add ? l10n.noteOptional : l10n.reason,
          required: !add,
          maxLength: 300,
        ),
      ],
      onSave: () async {
        final delta = int.parse(quantity.text) * (add ? 1 : -1);
        applied = await ref
            .read(outboxProvider.notifier)
            .add(
              PendingStockChange(
                requestId: requestId.forContent([delta, note.text]),
                productId: productId,
                productName: item.product.nameAr,
                delta: delta,
                reason: add ? StockReason.restock : StockReason.adjustment,
                note: optionalText(note),
              ),
            );
      },
    );
    if (!saved) return;
    ref
      ..invalidate(movementsProvider(productId))
      ..invalidate(dashboardProvider);
    if (!applied) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.savedForLater)));
    }
  }

  Future<void> _threshold(
    BuildContext context,
    WidgetRef ref,
    InventoryItem item,
  ) async {
    final l10n = AdminL10n.of(context);
    final value = TextEditingController(text: '${item.lowStockThreshold}');
    final saved = await showFormDialog(
      context,
      title: l10n.lowStockThreshold,
      fields: (_, _) => [
        NumberField(
          controller: value,
          label: l10n.lowStockThreshold,
          max: 100000,
        ),
      ],
      onSave: () => ref
          .read(panelCatalogRepositoryProvider)
          .setLowStockThreshold(productId, int.parse(value.text)),
    );
    if (saved) ref.invalidate(inventoryProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final movements = movementsProvider(productId);
    return PageFrame(
      title: l10n.inventory,
      maxWidth: 720,
      onRefresh: () async {
        ref.invalidate(movements);
        ref.invalidate(inventoryProvider);
        await ref.read(inventoryProvider.future);
      },
      children: [
        AsyncView(
          value: ref.watch(inventoryProvider),
          onRetry: () => ref.invalidate(inventoryProvider),
          builder: (items) {
            final item = items
                .where((item) => item.productId == productId)
                .firstOrNull;
            if (item == null) return const NothingHere();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              spacing: Spacing.md,
              children: [
                PaddedCard(
                  children: [
                    Text(
                      context.pick(item.product.nameAr, item.product.nameEn),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    InfoRow(
                      label: l10n.quantity,
                      value: '${item.quantity}',
                      emphasized: true,
                    ),
                    InfoRow(
                      label: l10n.lowStockThreshold,
                      value: '${item.lowStockThreshold}',
                    ),
                    const SizedBox(height: Spacing.sm),
                    Wrap(
                      spacing: Spacing.sm,
                      runSpacing: Spacing.sm,
                      children: [
                        FilledButton(
                          onPressed: () =>
                              _change(context, ref, item, add: true),
                          child: Text(l10n.addStock),
                        ),
                        OutlinedButton(
                          onPressed: () =>
                              _change(context, ref, item, add: false),
                          child: Text(l10n.removeStock),
                        ),
                        TextButton(
                          onPressed: () => _threshold(context, ref, item),
                          child: Text(l10n.lowStockThreshold),
                        ),
                      ],
                    ),
                  ],
                ),
                SectionTitle(l10n.movements),
                AsyncView(
                  value: ref.watch(movements),
                  onRetry: () => ref.invalidate(movements),
                  builder: (movements) => movements.isEmpty
                      ? Text(l10n.noMovements)
                      : PaddedCard(
                          children: [
                            for (final movement in movements)
                              InfoRow(
                                label: [
                                  l10n.stockReason(movement.reason.wireValue),
                                  context.formatDateTime(movement.createdAt),
                                  ?movement.note,
                                ].join('\n'),
                                value:
                                    '${signed(movement.delta)}\n'
                                    '${l10n.quantityIs(movement.quantityAfter)}',
                              ),
                          ],
                        ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
