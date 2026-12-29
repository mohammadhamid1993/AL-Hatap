import 'package:core/core.dart';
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
import '../comments/comments_screen.dart' show CommentsToggle;

class ProductEditor extends ConsumerWidget {
  const ProductEditor({this.id, super.key});

  /// Null to add a new one.
  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final id = this.id;
    final product = id == null ? null : ref.watch(panelProductProvider(id));
    return PageFrame(
      title: id == null ? l10n.newProduct : l10n.editProduct,
      maxWidth: 720,
      actions: [
        if (id != null)
          TextButton(
            onPressed: () => context.go(Routes.stock(id)),
            child: Text(l10n.inventory),
          ),
      ],
      children: [
        if (product == null)
          const _ProductForm(null)
        else if (product.hasValue && product.value == null)
          const NothingHere()
        else
          AsyncView(
            value: product,
            onRetry: () => ref.invalidate(panelProductProvider(id!)),
            builder: (product) => _ProductForm(product),
          ),
      ],
    );
  }
}

class _ProductForm extends ConsumerStatefulWidget {
  const _ProductForm(this.product);

  final Product? product;

  @override
  ConsumerState<_ProductForm> createState() => _ProductFormState();
}

class _ProductFormState extends ConsumerState<_ProductForm> {
  final _form = GlobalKey<FormState>();
  final _stockRequest = newId();
  late final Product? _before = widget.product;
  late final _id = _before?.id ?? newId();
  late final _nameAr = TextEditingController(text: _before?.nameAr);
  late final _nameEn = TextEditingController(text: _before?.nameEn);
  late final _textAr = TextEditingController(text: _before?.descriptionAr);
  late final _textEn = TextEditingController(text: _before?.descriptionEn);
  late final _price = TextEditingController(text: _before?.price.toString());
  late final _oldPrice = TextEditingController(
    text: _before?.oldPrice?.toString(),
  );
  late DateTime? _discountEnds = lastDayBefore(_before?.discountEndsAt);
  final _quantity = TextEditingController(text: '0');
  late String? _categoryId = _before?.categoryId;
  late bool _featured = _before?.isFeatured ?? false;
  late bool _active = _before?.isActive ?? true;
  late bool _fitsAll = _before?.fitsAllVehicles ?? false;
  late List<VehicleFit> _fits = [...?_before?.fits];
  late List<ProductSpec> _specs = [...?_before?.specs];
  late List<Object> _pictures = [...?_before?.images];

  @override
  void dispose() {
    for (final controller in [
      _nameAr,
      _nameEn,
      _textAr,
      _textEn,
      _price,
      _oldPrice,
      _quantity,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final catalog = ref.read(panelCatalogRepositoryProvider);
    final name = _nameAr.text.trim();
    await catalog.saveProduct(
      Product(
        id: _id,
        categoryId: _categoryId!,
        nameAr: name,
        nameEn: optionalText(_nameEn),
        descriptionAr: _textAr.text.trim(),
        descriptionEn: optionalText(_textEn),
        price: int.parse(_price.text),
        oldPrice: int.tryParse(_oldPrice.text),
        discountEndsAt: _oldPrice.text.isEmpty ? null : endOf(_discountEnds),
        specs: _specs,
        fitsAllVehicles: _fitsAll,
        fits: _fits,
        isFeatured: _featured,
        isActive: _active,
      ),
      isNew: _before == null,
    );
    await catalog.saveImages(
      ofProduct: true,
      ownerId: _id,
      pictures: _pictures,
    );
    final quantity = int.parse(_quantity.text);
    if (_before == null && quantity > 0) {
      await ref
          .read(outboxProvider.notifier)
          .add(
            PendingStockChange(
              requestId: _stockRequest,
              productId: _id,
              productName: name,
              delta: quantity,
              reason: StockReason.initial,
            ),
          );
    }
    _done();
  }

  Future<void> _delete() async {
    if (!await confirm(
      context,
      title: _nameAr.text,
      message: AdminL10n.of(context).deleteForever,
      action: SharedL10n.of(context).delete,
    )) {
      return;
    }
    await ref.read(panelCatalogRepositoryProvider).deleteProduct(_before!);
    _done();
  }

  void _done() {
    ref
      ..invalidate(panelProductsProvider)
      ..invalidate(panelProductProvider(_id))
      ..invalidate(inventoryProvider);
    if (mounted) context.goInstead(Routes.products);
  }

  Future<void> _addSpec() async {
    final l10n = AdminL10n.of(context);
    final fields = [for (var i = 0; i < 4; i++) TextEditingController()];
    final added = await showFormDialog(
      context,
      title: l10n.addSpec,
      action: SharedL10n.of(context).add,
      fields: (_, _) => [
        AppTextField(
          controller: fields[0],
          label: l10n.specLabelAr,
          required: true,
          maxLength: 80,
        ),
        AppTextField(
          controller: fields[1],
          label: l10n.specValueAr,
          required: true,
          maxLength: 200,
        ),
        AppTextField(
          controller: fields[2],
          label: l10n.specLabelEn,
          ltr: true,
          maxLength: 80,
        ),
        AppTextField(
          controller: fields[3],
          label: l10n.specValueEn,
          ltr: true,
          maxLength: 200,
        ),
      ],
      onSave: () async {},
    );
    if (!added) return;
    setState(
      () => _specs = [
        ..._specs,
        ProductSpec(
          labelAr: fields[0].text.trim(),
          valueAr: fields[1].text.trim(),
          labelEn: optionalText(fields[2]),
          valueEn: optionalText(fields[3]),
        ),
      ],
    );
  }

  Future<void> _addFit() async {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final makes = await ref.read(vehicleMakesProvider.future);
    final models = await ref.read(vehicleModelsProvider.future);
    if (!mounted) return;
    final from = TextEditingController();
    final to = TextEditingController();
    String? makeId;
    String? modelId;
    final latest = baghdadToday().year + 1;
    final added = await showFormDialog(
      context,
      title: l10n.addFit,
      action: shared.add,
      fields: (context, setState) => [
        DropdownButtonFormField<String>(
          isExpanded: true,
          menuMaxHeight: 400,
          decoration: InputDecoration(labelText: shared.make),
          items: [
            for (final make in makes)
              DropdownMenuItem(
                value: make.id,
                child: Text(context.pick(make.nameAr, make.nameEn)),
              ),
          ],
          onChanged: (id) => setState(() {
            makeId = id;
            modelId = null;
          }),
          validator: (id) => id == null ? shared.fieldRequired : null,
        ),
        DropdownButtonFormField<String?>(
          key: ValueKey(makeId),
          isExpanded: true,
          menuMaxHeight: 400,
          decoration: InputDecoration(labelText: shared.model),
          items: [
            DropdownMenuItem(child: Text(l10n.allModels)),
            for (final model in models)
              if (model.makeId == makeId)
                DropdownMenuItem(
                  value: model.id,
                  child: Text(context.pick(model.nameAr, model.nameEn)),
                ),
          ],
          onChanged: (id) => modelId = id,
        ),
        NumberField(
          controller: from,
          label: l10n.yearFrom,
          required: false,
          min: 1950,
          max: latest,
        ),
        NumberField(
          controller: to,
          label: l10n.yearTo,
          required: false,
          min: 1950,
          max: latest,
        ),
      ],
      onSave: () async {
        final (a, b) = (int.tryParse(from.text), int.tryParse(to.text));
        if (a != null && b != null && b < a) {
          throw const RejectedFailure('invalid_value');
        }
      },
    );
    if (!added) return;
    final fit = VehicleFit(
      makeId: makeId!,
      modelId: modelId,
      yearFrom: int.tryParse(from.text),
      yearTo: int.tryParse(to.text),
    );
    if (!_fits.contains(fit)) setState(() => _fits = [..._fits, fit]);
  }

  String _fitText(VehicleFit fit) {
    final make = ref
        .watch(vehicleMakesProvider)
        .value
        ?.where((m) => m.id == fit.makeId)
        .firstOrNull;
    final model = ref
        .watch(vehicleModelsProvider)
        .value
        ?.where((m) => m.id == fit.modelId)
        .firstOrNull;
    return [
      if (make != null) context.pick(make.nameAr, make.nameEn),
      if (fit.modelId == null)
        AdminL10n.of(context).allModels
      else if (model != null)
        context.pick(model.nameAr, model.nameEn),
      if (fit.yearFrom != null || fit.yearTo != null)
        '${fit.yearFrom ?? '…'} – ${fit.yearTo ?? '…'}',
    ].join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final categories =
        ref.watch(panelProductCategoriesProvider).value ?? const [];

    Widget removable(String text, VoidCallback onRemove) => ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(text),
      trailing: IconButton(
        onPressed: onRemove,
        tooltip: shared.delete,
        icon: const Icon(Icons.delete_outline),
      ),
    );

    return UnsavedForm(
      formKey: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          AppTextField(controller: _nameAr, label: l10n.nameAr, required: true),
          AppTextField(controller: _nameEn, label: l10n.nameEn, ltr: true),
          if (categories.isEmpty)
            OutlinedButton(
              onPressed: () => context.go(Routes.productCategories),
              child: Text(l10n.addCategoryFirst),
            ),
          DropdownButtonFormField<String>(
            key: ValueKey(categories.length),
            initialValue: categories.any((c) => c.id == _categoryId)
                ? _categoryId
                : null,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.category),
            items: [
              for (final category in categories)
                DropdownMenuItem(
                  value: category.id,
                  child: Text(context.pick(category.nameAr, category.nameEn)),
                ),
            ],
            onChanged: (id) => setState(() => _categoryId = id),
            validator: (id) => id == null ? shared.fieldRequired : null,
          ),
          NumberField(controller: _price, label: l10n.price),
          OldPriceField(controller: _oldPrice, price: _price),
          DiscountEndField(
            oldPrice: _oldPrice,
            value: _discountEnds,
            onChanged: (day) => setState(() => _discountEnds = day),
          ),
          if (_before == null)
            NumberField(
              controller: _quantity,
              label: l10n.initialQuantity,
              max: 100000,
            ),
          AppTextField(
            controller: _textAr,
            label: l10n.descriptionAr,
            maxLines: 4,
          ),
          AppTextField(
            controller: _textEn,
            label: l10n.descriptionEn,
            maxLines: 4,
            ltr: true,
          ),
          Toggle(
            label: l10n.featured,
            value: _featured,
            onChanged: (value) => setState(() => _featured = value),
          ),
          Toggle(
            label: l10n.visible,
            value: _active,
            onChanged: (value) => setState(() => _active = value),
          ),
          if (_before case final before?)
            CommentsToggle(
              target: (productId: _id, serviceId: null),
              isOpen: before.commentsOpen,
            ),
          PaddedCard(
            children: [
              Text(l10n.specs, style: Theme.of(context).textTheme.titleMedium),
              for (final spec in _specs)
                removable(
                  '${context.pick(spec.labelAr, spec.labelEn)}: '
                  '${context.pick(spec.valueAr, spec.valueEn)}',
                  () => setState(
                    () => _specs = _specs.where((s) => s != spec).toList(),
                  ),
                ),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: _specs.length < 30 ? _addSpec : null,
                  icon: const Icon(Icons.add),
                  label: Text(l10n.addSpec),
                ),
              ),
            ],
          ),
          PaddedCard(
            children: [
              Text(l10n.fits, style: Theme.of(context).textTheme.titleMedium),
              Toggle(
                label: l10n.fitsAll,
                value: _fitsAll,
                onChanged: (value) => setState(() => _fitsAll = value),
              ),
              if (!_fitsAll) ...[
                for (final fit in _fits)
                  removable(
                    _fitText(fit),
                    () => setState(
                      () => _fits = _fits.where((f) => f != fit).toList(),
                    ),
                  ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: ActionButton(
                    label: l10n.addFit,
                    icon: Icons.add,
                    style: ActionStyle.text,
                    onPressed: _addFit,
                  ),
                ),
              ],
            ],
          ),
          PicturesEditor(
            pictures: _pictures,
            onChanged: (pictures) => setState(() => _pictures = pictures),
          ),
          ActionButton(label: shared.save, onPressed: _save),
          if (_before != null && ref.may(StaffArea.offers))
            NotifyButton(Routes.newBroadcast(product: _id)),
          if (_before != null)
            ActionButton(
              label: shared.delete,
              style: ActionStyle.destructive,
              onPressed: _delete,
            ),
        ],
      ),
    );
  }
}
