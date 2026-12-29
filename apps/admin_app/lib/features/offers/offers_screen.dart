import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class OffersScreen extends ConsumerWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: l10n.offers,
      onRefresh: () => ref.refresh(panelOffersProvider.future),
      actions: [
        OutlinedButton.icon(
          onPressed: () => context.go(Routes.message),
          icon: const Icon(Icons.send_outlined),
          label: Text(l10n.sendMessage),
        ),
        OutlinedButton.icon(
          onPressed: () => context.go(Routes.coupons),
          icon: const Icon(Icons.confirmation_number_outlined),
          label: Text(l10n.coupons),
        ),
        FilledButton.icon(
          onPressed: () => context.go(Routes.newOffer),
          icon: const Icon(Icons.add),
          label: Text(SharedL10n.of(context).add),
        ),
      ],
      children: [
        AsyncView(
          value: ref.watch(panelOffersProvider),
          onRetry: () => ref.invalidate(panelOffersProvider),
          builder: (offers) => offers.isEmpty
              ? EmptyState(
                  icon: Icons.campaign_outlined,
                  title: l10n.noOffers,
                  message: l10n.noOffersMessage,
                )
              : ResponsiveGrid(
                  minItemWidth: 300,
                  children: [
                    for (final offer in offers)
                      Card(
                        child: InkWell(
                          onTap: () => context.go(Routes.offer(offer.id)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              AspectRatio(
                                aspectRatio: 16 / 9,
                                child: CatalogPicture(offer.imagePath),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(Spacing.md),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  spacing: Spacing.xs,
                                  children: [
                                    Text(
                                      context.pick(
                                        offer.titleAr,
                                        offer.titleEn,
                                      ),
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                    _OfferState(offer),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}

class _OfferState extends StatelessWidget {
  const _OfferState(this.offer);

  final Offer offer;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final colors = StatusColors.of(context);
    final grey = Theme.of(context).colorScheme.onSurfaceVariant;
    final now = DateTime.now();
    final (label, color) = switch (offer) {
      Offer(isActive: false) => (l10n.stopped, grey),
      Offer(:final endsAt?) when !endsAt.isAfter(now) => (l10n.expired, grey),
      Offer(:final startsAt) when startsAt.isAfter(now) => (
        l10n.startsOn(context.formatDate(startsAt)),
        colors.info,
      ),
      _ => (l10n.showingNow, colors.success),
    };
    return StatusChip(label: label, color: color);
  }
}

class OfferEditor extends ConsumerWidget {
  const OfferEditor({this.id, super.key});

  /// Null to add a new one.
  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: id == null ? l10n.newOffer : l10n.editOffer,
      maxWidth: 640,
      children: [
        AsyncView(
          value: ref.watch(panelOffersProvider),
          onRetry: () => ref.invalidate(panelOffersProvider),
          builder: (offers) {
            final offer = offers.where((o) => o.id == id).firstOrNull;
            return id != null && offer == null
                ? const NothingHere()
                : _OfferForm(offer);
          },
        ),
      ],
    );
  }
}

enum _Link { none, product, service }

class _OfferForm extends ConsumerStatefulWidget {
  const _OfferForm(this.offer);

  final Offer? offer;

  @override
  ConsumerState<_OfferForm> createState() => _OfferFormState();
}

class _OfferFormState extends ConsumerState<_OfferForm> {
  final _form = GlobalKey<FormState>();
  late final Offer? _before = widget.offer;
  late final _id = _before?.id ?? newId();
  late final _titleAr = TextEditingController(text: _before?.titleAr);
  late final _titleEn = TextEditingController(text: _before?.titleEn);
  late DateTime _starts = _before == null
      ? baghdadToday()
      : dayOf(_before.startsAt);

  /// The last day it shows.
  late DateTime? _ends = lastDayBefore(_before?.endsAt);
  late bool _active = _before?.isActive ?? true;
  late _Link _link = _before?.productId != null
      ? _Link.product
      : _before?.serviceId != null
      ? _Link.service
      : _Link.none;
  late String? _productId = _before?.productId;
  late String? _serviceId = _before?.serviceId;
  Photo? _picture;
  bool _pictureMissing = false;

  @override
  void dispose() {
    _titleAr.dispose();
    _titleEn.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final valid = _form.currentState!.validate();
    setState(() => _pictureMissing = _picture == null && _before == null);
    if (!valid || _pictureMissing) return;
    await ref
        .read(panelCatalogRepositoryProvider)
        .saveOffer(
          Offer(
            id: _id,
            titleAr: _titleAr.text.trim(),
            titleEn: optionalText(_titleEn),
            imagePath: _before?.imagePath ?? '',
            startsAt: fromBaghdadTime(_starts),
            endsAt: endOf(_ends),
            productId: _link == _Link.product ? _productId : null,
            serviceId: _link == _Link.service ? _serviceId : null,
            isActive: _active,
            sortOrder: _before?.sortOrder ?? 0,
          ),
          isNew: _before == null,
          picture: _picture,
        );
    _done();
  }

  /// Sends what is saved, not what is typed.
  Future<void> _announce() async {
    final l10n = AdminL10n.of(context);
    final messenger = ScaffoldMessenger.of(context);
    if (!await confirm(
      context,
      title: l10n.announce,
      message: l10n.announceMessage,
      action: l10n.announce,
    )) {
      return;
    }
    final count = await ref
        .read(operationsRepositoryProvider)
        .announceOffer(_id);
    messenger.showSnackBar(SnackBar(content: Text(l10n.announced('$count'))));
  }

  void _done() {
    ref.invalidate(panelOffersProvider);
    if (mounted) context.goInstead(Routes.offers);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final products = ref.watch(inventoryProvider).value ?? const [];
    final services = ref.watch(panelServicesProvider).value ?? const [];
    return UnsavedForm(
      formKey: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          ClipRRect(
            borderRadius: Radii.card,
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: _picture == null
                  ? CatalogPicture(_before?.imagePath)
                  : Image.memory(_picture!.bytes, fit: BoxFit.cover),
            ),
          ),
          if (_pictureMissing)
            Text(
              l10n.pictureRequired,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ActionButton(
            label: l10n.choosePicture,
            icon: Icons.add_a_photo_outlined,
            style: ActionStyle.outlined,
            onPressed: () async {
              final photo = await ref.read(deviceServicesProvider).pickPhoto();
              if (photo == null || !mounted) return;
              setState(() => _picture = photo);
              UnsavedForm.changed(_form.currentContext!);
            },
          ),
          AppTextField(
            controller: _titleAr,
            label: l10n.titleAr,
            required: true,
          ),
          AppTextField(controller: _titleEn, label: l10n.titleEn, ltr: true),
          DateField(
            label: l10n.startsOnLabel,
            value: _starts,
            onChanged: (day) => setState(() {
              _starts = day!;
              if (_ends != null && _ends!.isBefore(_starts)) _ends = _starts;
            }),
          ),
          DateField(
            label: l10n.endsOnLabel,
            value: _ends,
            first: _starts,
            clearable: true,
            onChanged: (day) => setState(() => _ends = day),
          ),
          DropdownButtonFormField<_Link>(
            initialValue: _link,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.opens),
            items: [
              for (final link in _Link.values)
                DropdownMenuItem(
                  value: link,
                  child: Text(switch (link) {
                    _Link.none => l10n.none,
                    _Link.product => l10n.product,
                    _Link.service => l10n.service,
                  }),
                ),
            ],
            onChanged: (link) => setState(() => _link = link!),
          ),
          if (_link == _Link.product)
            DropdownButtonFormField<String>(
              key: ValueKey(('product', products.length)),
              initialValue: products.any((p) => p.productId == _productId)
                  ? _productId
                  : null,
              isExpanded: true,
              menuMaxHeight: 400,
              decoration: InputDecoration(labelText: l10n.product),
              items: [
                for (final item in products)
                  DropdownMenuItem(
                    value: item.productId,
                    child: Text(
                      context.pick(item.product.nameAr, item.product.nameEn),
                    ),
                  ),
              ],
              onChanged: (id) => _productId = id,
              validator: (id) => id == null ? shared.fieldRequired : null,
            ),
          if (_link == _Link.service)
            DropdownButtonFormField<String>(
              key: ValueKey(('service', services.length)),
              initialValue: services.any((s) => s.id == _serviceId)
                  ? _serviceId
                  : null,
              isExpanded: true,
              menuMaxHeight: 400,
              decoration: InputDecoration(labelText: l10n.service),
              items: [
                for (final service in services)
                  DropdownMenuItem(
                    value: service.id,
                    child: Text(context.pick(service.nameAr, service.nameEn)),
                  ),
              ],
              onChanged: (id) => _serviceId = id,
              validator: (id) => id == null ? shared.fieldRequired : null,
            ),
          Toggle(
            label: l10n.activeOffer,
            value: _active,
            onChanged: (value) => setState(() => _active = value),
          ),
          ActionButton(label: shared.save, onPressed: _save),
          if (_before != null) ...[
            ActionButton(
              label: l10n.announce,
              icon: Icons.campaign_outlined,
              style: ActionStyle.outlined,
              onPressed: _announce,
            ),
            ActionButton(
              label: shared.delete,
              style: ActionStyle.destructive,
              onPressed: () async {
                if (!await confirm(
                  context,
                  title: _before.titleAr,
                  message: l10n.deleteForever,
                  action: shared.delete,
                )) {
                  return;
                }
                await ref
                    .read(panelCatalogRepositoryProvider)
                    .deleteOffer(_before);
                _done();
              },
            ),
          ],
        ],
      ),
    );
  }
}
