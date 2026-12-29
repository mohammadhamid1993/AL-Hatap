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

class CouponsScreen extends ConsumerWidget {
  const CouponsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: l10n.coupons,
      maxWidth: 720,
      onRefresh: () => ref.refresh(couponsProvider.future),
      actions: [
        FilledButton.icon(
          onPressed: () => context.go(Routes.newCoupon),
          icon: const Icon(Icons.add),
          label: Text(SharedL10n.of(context).add),
        ),
      ],
      children: [
        AsyncView(
          value: ref.watch(couponsProvider),
          onRetry: () => ref.invalidate(couponsProvider),
          builder: (coupons) => coupons.isEmpty
              ? EmptyState(
                  icon: Icons.confirmation_number_outlined,
                  title: l10n.noCoupons,
                  message: l10n.noCouponsMessage,
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: Spacing.md,
                  children: [for (final coupon in coupons) _Coupon(coupon)],
                ),
        ),
      ],
    );
  }
}

class _Coupon extends StatelessWidget {
  const _Coupon(this.coupon);

  final Coupon coupon;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final theme = Theme.of(context);
    final colors = StatusColors.of(context);
    final grey = theme.colorScheme.onSurfaceVariant;
    final now = DateTime.now();
    final maxUses = coupon.maxUses;
    final (label, color) = switch (coupon) {
      Coupon(isActive: false) => (l10n.stopped, grey),
      Coupon(:final endsAt?) when !endsAt.isAfter(now) => (l10n.expired, grey),
      Coupon(:final startsAt) when startsAt.isAfter(now) => (
        l10n.startsOn(context.formatDate(startsAt)),
        colors.info,
      ),
      _ when maxUses != null && coupon.uses >= maxUses => (l10n.usedUp, grey),
      _ => (l10n.activeCoupon, colors.success),
    };
    return PaddedCard(
      onTap: () => context.go(Routes.coupon(coupon.id)),
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: Spacing.md,
          runSpacing: Spacing.xs,
          children: [
            Text(
              coupon.code,
              textDirection: TextDirection.ltr,
              style: theme.textTheme.titleMedium,
            ),
            StatusChip(label: label, color: color),
          ],
        ),
        InfoRow(
          label: maxUses == null
              ? l10n.couponUsesOpen('${coupon.uses}')
              : l10n.couponUses('${coupon.uses}', '$maxUses'),
          value: coupon.percent == null
              ? context.money(coupon.amount!)
              : '${coupon.percent}%',
        ),
      ],
    );
  }
}

class CouponEditor extends ConsumerWidget {
  const CouponEditor({this.id, super.key});

  /// Null to add a new one.
  final String? id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: id == null ? l10n.newCoupon : l10n.editCoupon,
      maxWidth: 640,
      children: [
        AsyncView(
          value: ref.watch(couponsProvider),
          onRetry: () => ref.invalidate(couponsProvider),
          builder: (coupons) {
            final coupon = coupons.where((c) => c.id == id).firstOrNull;
            return id != null && coupon == null
                ? const NothingHere()
                : _CouponForm(coupon);
          },
        ),
      ],
    );
  }
}

class _CouponForm extends ConsumerStatefulWidget {
  const _CouponForm(this.coupon);

  final Coupon? coupon;

  @override
  ConsumerState<_CouponForm> createState() => _CouponFormState();
}

class _CouponFormState extends ConsumerState<_CouponForm> {
  final _form = GlobalKey<FormState>();
  late final Coupon? _before = widget.coupon;
  late final _id = _before?.id ?? newId();
  late final _code = TextEditingController(text: _before?.code);
  late bool _isPercent = _before?.amount == null;
  late final _percent = _number(_before?.percent);
  late final _amount = _number(_before?.amount);
  late final _most = _number(_before?.maxDiscount);
  late final _least = _number(_before?.minSubtotal ?? 0);
  late final _uses = _number(_before?.maxUses);
  late final _usesEach = _number(_before?.maxUsesPerCustomer ?? 1);
  late DateTime _starts = _before == null
      ? baghdadToday()
      : dayOf(_before.startsAt);
  late DateTime? _ends = lastDayBefore(_before?.endsAt);
  late bool _active = _before?.isActive ?? true;

  static TextEditingController _number(int? value) =>
      TextEditingController(text: value?.toString());

  @override
  void dispose() {
    for (final controller in [
      _code,
      _percent,
      _amount,
      _most,
      _least,
      _uses,
      _usesEach,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    await ref
        .read(panelCatalogRepositoryProvider)
        .saveCoupon(
          Coupon(
            id: _id,
            code: _clean(_code.text),
            percent: _isPercent ? int.parse(_percent.text) : null,
            amount: _isPercent ? null : int.parse(_amount.text),
            maxDiscount: _isPercent ? int.tryParse(_most.text) : null,
            minSubtotal: int.parse(_least.text),
            startsAt: fromBaghdadTime(_starts),
            endsAt: endOf(_ends),
            maxUses: int.tryParse(_uses.text),
            maxUsesPerCustomer: int.parse(_usesEach.text),
            isActive: _active,
          ),
          isNew: _before == null,
        );
    _done();
  }

  static String _clean(String code) =>
      westernDigits(code).replaceAll(RegExp(r'\s'), '').toUpperCase();

  void _done() {
    ref.invalidate(couponsProvider);
    if (mounted) context.goInstead(Routes.coupons);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    return UnsavedForm(
      formKey: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          Text(l10n.couponStoreOnly),
          AppTextField(
            controller: _code,
            label: l10n.couponCode,
            helper: l10n.couponCodeHelp,
            ltr: true,
            maxLength: 20,
            validator: (value) =>
                RegExp(r'^[A-Z0-9]{3,20}$').hasMatch(_clean(value))
                ? null
                : l10n.couponCodeHelp,
          ),
          DropdownButtonFormField<bool>(
            initialValue: _isPercent,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.couponKind),
            items: [
              DropdownMenuItem(value: true, child: Text(l10n.couponPercent)),
              DropdownMenuItem(value: false, child: Text(l10n.couponAmount)),
            ],
            onChanged: (value) => setState(() => _isPercent = value!),
          ),
          if (_isPercent) ...[
            NumberField(
              key: const ValueKey('percent'),
              controller: _percent,
              label: l10n.percentOff,
              min: 1,
              max: 100,
            ),
            NumberField(
              controller: _most,
              label: l10n.maxDiscount,
              required: false,
              min: 1,
            ),
          ] else
            NumberField(
              key: const ValueKey('amount'),
              controller: _amount,
              label: l10n.amountOff,
              min: 1,
            ),
          NumberField(controller: _least, label: l10n.minSubtotal),
          NumberField(
            controller: _uses,
            label: l10n.maxUses,
            required: false,
            min: 1,
          ),
          NumberField(
            controller: _usesEach,
            label: l10n.maxUsesPerCustomer,
            min: 1,
            max: 1000,
          ),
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
          Toggle(
            label: l10n.activeCoupon,
            value: _active,
            onChanged: (value) => setState(() => _active = value),
          ),
          ActionButton(label: shared.save, onPressed: _save),
          if (_before != null)
            ActionButton(
              label: shared.delete,
              style: ActionStyle.destructive,
              onPressed: () async {
                if (!await confirm(
                  context,
                  title: _before.code,
                  message: l10n.deleteForever,
                  action: shared.delete,
                )) {
                  return;
                }
                await ref
                    .read(panelCatalogRepositoryProvider)
                    .deleteCoupon(_before.id);
                _done();
              },
            ),
        ],
      ),
    );
  }
}
