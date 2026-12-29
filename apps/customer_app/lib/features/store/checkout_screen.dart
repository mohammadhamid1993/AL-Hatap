import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart';
import 'package:validators/validators.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../sound/sounds.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import '../auth/auth_screens.dart';
import 'cart_screen.dart';
import 'location_picker.dart' deferred as map;

class CheckoutScreen extends ConsumerWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    return PageFrame(
      title: l10n.checkout,
      maxWidth: 640,
      children: [
        AccountOnly(
          child: ref.watch(cartProvider).isEmpty
              ? const EmptyCart()
              : AsyncView(
                  value: ref.watch(profileProvider),
                  onRetry: () => ref.invalidate(profileProvider),
                  builder: (profile) => _CheckoutForm(profile!),
                ),
        ),
      ],
    );
  }
}

class _CheckoutForm extends ConsumerStatefulWidget {
  const _CheckoutForm(this.profile);

  final Profile profile;

  @override
  ConsumerState<_CheckoutForm> createState() => _CheckoutFormState();
}

class _CheckoutFormState extends ConsumerState<_CheckoutForm> {
  final _form = GlobalKey<FormState>();
  final _apply = GlobalKey<ActionButtonState>();
  final _requestId = RequestId();
  late final _name = TextEditingController(text: widget.profile.fullName);
  late final _phone = TextEditingController(
    text: localIraqiPhone(widget.profile.phone ?? ''),
  );
  final _note = TextEditingController();
  final _code = TextEditingController();

  /// Accepted by the server for this cart.
  String? _coupon;

  /// The code was applied on sending, so the total is not the one they saw.
  bool _totalChanged = false;
  FulfillmentMethod _method = FulfillmentMethod.pickup;
  String? _governorateId;
  GeoPoint? _location;
  bool _locationMissing = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _note.dispose();
    _code.dispose();
    super.dispose();
  }

  bool get _delivery => _method == FulfillmentMethod.delivery;

  Future<void> _applyCoupon(QuoteKey key) async {
    final code = _code.text.trim();
    if (code.isEmpty) return;
    // Says why when the code is of no use here.
    await ref
        .read(orderRepositoryProvider)
        .quote(
          ref.read(cartProvider),
          key.method,
          governorateId: key.governorateId,
          coupon: code,
        );
    if (mounted) setState(() => _coupon = code);
  }

  Future<void> _send(Quote quote, QuoteKey key) async {
    final valid = _form.currentState!.validate();
    setState(() => _locationMissing = _delivery && _location == null);
    if (!valid || _locationMissing) return;
    // Typed but not applied: they expect the discount, so the new total shows
    // before anything is sent.
    if (_coupon == null && _code.text.trim().isNotEmpty) {
      await _applyCoupon(key);
      if (mounted) setState(() => _totalChanged = true);
      return;
    }

    final note = _note.text.trim();
    final address = _delivery
        ? DeliveryAddress(
            name: _name.text.trim(),
            phone: _phone.text,
            governorateId: _governorateId!,
            latitude: _location!.latitude,
            longitude: _location!.longitude,
            notes: note,
          )
        : null;
    final lines = ref.read(cartProvider);
    final String id;
    try {
      id = await ref
          .read(orderRepositoryProvider)
          .create(
            requestId: _requestId.forContent([
              [for (final line in lines) line.toJson()],
              _method.wireValue,
              quote.total,
              address?.toJson(),
              note,
              _coupon,
            ]),
            lines: lines,
            method: _method,
            expectedTotal: quote.total,
            address: address,
            note: _delivery ? null : note,
            coupon: _coupon,
          );
    } on RejectedFailure {
      // The new price, or the product that is gone, must show on the page.
      ref
        ..invalidate(quoteProvider)
        ..invalidate(cartProductsProvider);
      rethrow;
    }
    if (!mounted) return;
    ref.read(soundsProvider.notifier).play(AppSound.sent);
    final l10n = CustomerL10n.of(context);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.orderSent)));
    context.goInstead(Routes.order(id));
    ref
      ..invalidate(ordersProvider)
      ..read(cartProvider.notifier).clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final shared = SharedL10n.of(context);
    final deliveryEnabled = ref.watch(deliveryEnabledProvider).value ?? false;
    final governorates = ref.watch(governoratesProvider).value ?? const [];
    final needsGovernorate = _delivery && _governorateId == null;
    final quoteKey = (
      method: _method,
      governorateId: _delivery ? _governorateId : null,
      coupon: _coupon,
    );

    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          Text(
            l10n.receiveMethod,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SegmentedButton<FulfillmentMethod>(
            showSelectedIcon: false,
            segments: [
              for (final method in [
                FulfillmentMethod.pickup,
                if (deliveryEnabled) FulfillmentMethod.delivery,
              ])
                ButtonSegment(
                  value: method,
                  label: Text(shared.fulfillment(method.wireValue)),
                ),
            ],
            selected: {_method},
            onSelectionChanged: (values) =>
                setState(() => _method = values.single),
          ),
          // Otherwise they would think the centre does not deliver.
          if (ref.watch(deliveryEnabledProvider) case AsyncValue(
            :final error?,
            hasValue: false,
          ))
            ErrorNotice(
              error: error,
              onRetry: () => ref.invalidate(deliveryEnabledProvider),
            ),
          if (_delivery) ...[
            NameField(controller: _name),
            PhoneField(controller: _phone),
            if (ref.watch(governoratesProvider) case AsyncValue(
              :final error?,
              hasValue: false,
            ))
              ErrorNotice(
                error: error,
                onRetry: () => ref.invalidate(governoratesProvider),
              )
            else
              DropdownButtonFormField<String>(
                initialValue: _governorateId,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.governorate),
                items: [
                  for (final g in governorates)
                    DropdownMenuItem(
                      value: g.id,
                      child: Text(context.pick(g.nameAr, g.nameEn)),
                    ),
                ],
                onChanged: (id) => setState(() => _governorateId = id),
                validator: (id) => id == null ? shared.fieldRequired : null,
              ),
            PaddedCard(
              children: [
                Row(
                  spacing: Spacing.sm,
                  children: [
                    Icon(
                      _location == null
                          ? Icons.location_off_outlined
                          : Icons.where_to_vote_outlined,
                      color: _location == null
                          ? null
                          : StatusColors.of(context).success,
                    ),
                    Expanded(
                      child: Text(
                        _location == null
                            ? l10n.locationRequired
                            : l10n.locationChosen,
                        style: _locationMissing
                            ? TextStyle(
                                color: Theme.of(context).colorScheme.error,
                              )
                            : null,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Spacing.sm),
                OutlinedButton.icon(
                  onPressed: () => runAction(context, () async {
                    await map.loadLibrary();
                    if (!context.mounted) return;
                    final picked = await map.pickLocation(context, _location);
                    if (picked != null && mounted) {
                      setState(() {
                        _location = picked;
                        _locationMissing = false;
                      });
                    }
                  }),
                  icon: const Icon(Icons.map_outlined),
                  label: Text(
                    _location == null ? l10n.chooseOnMap : l10n.changeLocation,
                  ),
                ),
                const SizedBox(height: Spacing.sm),
                Text(
                  l10n.locationPrivacy,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ],
          AppTextField(
            controller: _note,
            label: l10n.noteOptional,
            maxLength: 300,
            maxLines: 3,
          ),
          if (_coupon case final coupon?)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: InputChip(
                avatar: const Icon(Icons.confirmation_number_outlined),
                label: Text(coupon, textDirection: TextDirection.ltr),
                deleteButtonTooltipMessage: l10n.couponRemove,
                onDeleted: () => setState(() => _coupon = null),
              ),
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Spacing.sm,
              children: [
                Expanded(
                  child: AppTextField(
                    controller: _code,
                    label: l10n.coupon,
                    ltr: true,
                    maxLength: 20,
                    onSubmitted: () => _apply.currentState?.run(),
                  ),
                ),
                ActionButton(
                  key: _apply,
                  label: l10n.couponApply,
                  style: ActionStyle.outlined,
                  onPressed: () => _applyCoupon(quoteKey),
                ),
              ],
            ),
          // The fee depends on the governorate.
          if (needsGovernorate)
            FilledButton(onPressed: null, child: Text(l10n.sendOrder))
          else
            AsyncView(
              value: ref.watch(quoteProvider(quoteKey)),
              onRetry: () => ref.invalidate(quoteProvider(quoteKey)),
              builder: (quote) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Spacing.md,
                children: [
                  PaddedCard(
                    children: [
                      InfoRow(
                        label: shared.subtotal,
                        value: context.money(quote.subtotal),
                      ),
                      if (quote.discount > 0)
                        InfoRow(
                          label: shared.discount,
                          value: '−${context.money(quote.discount)}',
                        ),
                      if (_delivery)
                        InfoRow(
                          label: shared.deliveryFee,
                          value: context.money(quote.deliveryFee),
                        ),
                      InfoRow(
                        label: shared.total,
                        value: context.money(quote.total),
                        emphasized: true,
                      ),
                      Text(shared.payInCash),
                    ],
                  ),
                  if (_totalChanged && _coupon != null)
                    Text(
                      l10n.couponCheckTotal,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                  ActionButton(
                    label: l10n.sendOrder,
                    onPressed: () => _send(quote, quoteKey),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
