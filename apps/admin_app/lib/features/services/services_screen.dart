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

class ServicesScreen extends ConsumerWidget {
  const ServicesScreen({super.key});

  Future<void> _editCategory(
    BuildContext context,
    WidgetRef ref,
    ServiceCategory category,
  ) async {
    final l10n = AdminL10n.of(context);
    final nameAr = TextEditingController(text: category.nameAr);
    final nameEn = TextEditingController(text: category.nameEn);
    var isActive = category.isActive;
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
          .updateServiceCategory(
            category.id,
            nameAr: nameAr.text.trim(),
            nameEn: optionalText(nameEn),
            isActive: isActive,
          ),
    );
    if (saved) ref.invalidate(panelServiceCategoriesProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final services = ref.watch(panelServicesProvider).value ?? const [];
    return PageFrame(
      title: l10n.services,
      onRefresh: () async {
        ref
          ..invalidate(panelServiceCategoriesProvider)
          ..invalidate(panelServicesProvider);
        await ref.read(panelServicesProvider.future);
      },
      actions: [
        FilledButton.icon(
          onPressed: () => context.go(Routes.newService),
          icon: const Icon(Icons.add),
          label: Text(SharedL10n.of(context).add),
        ),
      ],
      children: [
        AsyncView(
          value: ref.watch(panelServicesProvider),
          onRetry: () => ref.invalidate(panelServicesProvider),
          builder: (_) => AsyncView(
            value: ref.watch(panelServiceCategoriesProvider),
            onRetry: () => ref.invalidate(panelServiceCategoriesProvider),
            builder: (categories) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final category in categories) ...[
                  SectionTitle(
                    category.isActive
                        ? context.pick(category.nameAr, category.nameEn)
                        : '${context.pick(category.nameAr, category.nameEn)}'
                              ' (${l10n.hidden})',
                    action: IconButton(
                      onPressed: () => _editCategory(context, ref, category),
                      tooltip: SharedL10n.of(context).edit,
                      icon: const Icon(Icons.edit_outlined),
                    ),
                  ),
                  if (services
                          .where((s) => s.categoryId == category.id)
                          .toList()
                      case final group)
                    group.isEmpty
                        ? Text(l10n.categoryEmpty)
                        : ResponsiveGrid(
                            minItemWidth: 300,
                            children: [
                              for (final service in group)
                                _ServiceTile(service),
                            ],
                          ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _ServiceTile extends StatelessWidget {
  const _ServiceTile(this.service);

  final CarService service;

  @override
  Widget build(BuildContext context) => CatalogTile(
    onTap: () => context.go(Routes.service(service.id)),
    imagePath: service.images.firstOrNull?.storagePath,
    title: context.pick(service.nameAr, service.nameEn),
    subtitle:
        '${context.money(service.price)} · '
        '${SharedL10n.of(context).minutes(service.durationMinutes)}',
    isHidden: !service.isActive,
  );
}

class ServiceEditor extends ConsumerWidget {
  const ServiceEditor({this.id, super.key});

  /// Null to add a new one.
  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final services = ref.watch(panelServicesProvider);
    return PageFrame(
      title: id == null ? l10n.newService : l10n.editService,
      maxWidth: 720,
      children: [
        AsyncView(
          value: services,
          onRetry: () => ref.invalidate(panelServicesProvider),
          builder: (services) {
            final service = services.where((s) => s.id == id).firstOrNull;
            return id != null && service == null
                ? const NothingHere()
                : _ServiceForm(service);
          },
        ),
      ],
    );
  }
}

class _ServiceForm extends ConsumerStatefulWidget {
  const _ServiceForm(this.service);

  final CarService? service;

  @override
  ConsumerState<_ServiceForm> createState() => _ServiceFormState();
}

class _ServiceFormState extends ConsumerState<_ServiceForm> {
  final _form = GlobalKey<FormState>();
  late final CarService? _before = widget.service;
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
  late final _minutes = TextEditingController(
    text: _before?.durationMinutes.toString(),
  );
  late final _order = TextEditingController(text: '${_before?.sortOrder ?? 0}');
  late String? _categoryId = _before?.categoryId;
  late bool _starting = _before?.priceIsStarting ?? false;
  late bool _loyalty = _before?.countsForLoyalty ?? false;
  late bool _bookable = _before?.isBookable ?? true;
  late bool _active = _before?.isActive ?? true;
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
      _minutes,
      _order,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final catalog = ref.read(panelCatalogRepositoryProvider);
    await catalog.saveService(
      CarService(
        id: _id,
        categoryId: _categoryId!,
        nameAr: _nameAr.text.trim(),
        nameEn: optionalText(_nameEn),
        descriptionAr: _textAr.text.trim(),
        descriptionEn: optionalText(_textEn),
        price: int.parse(_price.text),
        oldPrice: int.tryParse(_oldPrice.text),
        discountEndsAt: _oldPrice.text.isEmpty ? null : endOf(_discountEnds),
        priceIsStarting: _starting,
        durationMinutes: int.parse(_minutes.text),
        countsForLoyalty: _loyalty,
        isBookable: _bookable,
        isActive: _active,
        sortOrder: int.parse(_order.text),
      ),
      isNew: _before == null,
    );
    await catalog.saveImages(
      ofProduct: false,
      ownerId: _id,
      pictures: _pictures,
    );
    _done();
  }

  Future<void> _delete() async {
    final l10n = AdminL10n.of(context);
    if (!await confirm(
      context,
      title: _nameAr.text,
      message: l10n.deleteForever,
      action: SharedL10n.of(context).delete,
    )) {
      return;
    }
    await ref.read(panelCatalogRepositoryProvider).deleteService(_before!);
    _done();
  }

  void _done() {
    ref.invalidate(panelServicesProvider);
    if (mounted) context.goInstead(Routes.services);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final categories =
        ref.watch(panelServiceCategoriesProvider).value ?? const [];
    return UnsavedForm(
      formKey: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          AppTextField(controller: _nameAr, label: l10n.nameAr, required: true),
          AppTextField(controller: _nameEn, label: l10n.nameEn, ltr: true),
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
          AppTextField(
            controller: _textAr,
            label: l10n.descriptionAr,
            helper: l10n.descriptionHelp,
            maxLines: 4,
          ),
          AppTextField(
            controller: _textEn,
            label: l10n.descriptionEn,
            helper: l10n.descriptionHelp,
            maxLines: 4,
            ltr: true,
          ),
          NumberField(controller: _price, label: l10n.price),
          OldPriceField(controller: _oldPrice, price: _price),
          DiscountEndField(
            oldPrice: _oldPrice,
            value: _discountEnds,
            onChanged: (day) => setState(() => _discountEnds = day),
          ),
          Toggle(
            label: l10n.priceIsStarting,
            value: _starting,
            onChanged: (value) => setState(() => _starting = value),
          ),
          NumberField(
            controller: _minutes,
            label: l10n.durationMinutes,
            min: 5,
            max: 1440,
          ),
          NumberField(
            controller: _order,
            label: l10n.sortOrder,
            helper: l10n.sortOrderHelp,
            max: 100000,
          ),
          Toggle(
            label: l10n.countsForLoyalty,
            value: _loyalty,
            onChanged: (value) => setState(() => _loyalty = value),
          ),
          Toggle(
            label: l10n.bookable,
            value: _bookable,
            onChanged: (value) => setState(() => _bookable = value),
          ),
          Toggle(
            label: l10n.visible,
            value: _active,
            onChanged: (value) => setState(() => _active = value),
          ),
          if (_before case final before?)
            CommentsToggle(
              target: (productId: null, serviceId: _id),
              isOpen: before.commentsOpen,
            ),
          PicturesEditor(
            pictures: _pictures,
            onChanged: (pictures) => setState(() => _pictures = pictures),
          ),
          ActionButton(label: shared.save, onPressed: _save),
          if (_before != null && ref.may(StaffArea.offers))
            NotifyButton(Routes.newBroadcast(service: _id)),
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
