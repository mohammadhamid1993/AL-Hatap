import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';
import 'package:validators/validators.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: SharedL10n.of(context).settings,
      maxWidth: 640,
      children: [
        Card(
          child: Column(
            children: [
              for (final (icon, label, route) in [
                (Icons.store_outlined, l10n.centre, Routes.centreSettings),
                (
                  Icons.event_outlined,
                  l10n.bookingSettings,
                  Routes.bookingSettings,
                ),
                (
                  Icons.local_shipping_outlined,
                  l10n.delivery,
                  Routes.deliverySettings,
                ),
                (
                  Icons.directions_car_outlined,
                  l10n.vehicleNames,
                  Routes.vehicleSettings,
                ),
                (
                  Icons.notifications_outlined,
                  l10n.sentNotifications,
                  Routes.sentNotifications,
                ),
                (Icons.history, l10n.auditLog, Routes.auditLog),
              ])
                ListTile(
                  leading: Icon(icon),
                  title: Text(label),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.go(route),
                ),
            ],
          ),
        ),
        const SizedBox(height: Spacing.md),
        const SettingsPanel(),
        const SizedBox(height: Spacing.md),
        ActionButton(
          label: SharedL10n.of(context).signOut,
          icon: Icons.logout,
          style: ActionStyle.outlined,
          onPressed: () => ref.read(authRepositoryProvider).signOut(),
        ),
      ],
    );
  }
}

class CentreSettingsScreen extends ConsumerWidget {
  const CentreSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => PageFrame(
    title: AdminL10n.of(context).centre,
    maxWidth: 640,
    children: [
      AsyncView(
        value: ref.watch(centreProvider),
        onRetry: () => ref.invalidate(centreProvider),
        builder: _CentreForm.new,
      ),
    ],
  );
}

class _CentreForm extends ConsumerStatefulWidget {
  const _CentreForm(this.centre);

  final CentreInfo centre;

  @override
  ConsumerState<_CentreForm> createState() => _CentreFormState();
}

class _CentreFormState extends ConsumerState<_CentreForm> {
  final _form = GlobalKey<FormState>();
  late final _phone = TextEditingController(
    text: localIraqiPhone(widget.centre.whatsappPhone ?? ''),
  );
  late final _addressAr = TextEditingController(text: widget.centre.addressAr);
  late final _addressEn = TextEditingController(text: widget.centre.addressEn);
  late final _location = TextEditingController(
    text: widget.centre.latitude == null
        ? null
        : '${widget.centre.latitude}, ${widget.centre.longitude}',
  );
  late final _count = TextEditingController(
    text: '${widget.centre.loyaltyRequiredCount}',
  );
  late final _days = TextEditingController(
    text: '${widget.centre.deliveryRetentionDays}',
  );
  late final _oilDays = TextEditingController(
    text: '${widget.centre.oilChangeIntervalDays}',
  );

  @override
  void dispose() {
    for (final controller in [
      _phone,
      _addressAr,
      _addressEn,
      _location,
      _count,
      _days,
      _oilDays,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  /// "33.3, 44.4" as Google Maps copies it.
  static (double, double)? _parse(String text) {
    final parts = text.split(',').map((p) => double.tryParse(p.trim()));
    return switch (parts.toList()) {
      [final latitude?, final longitude?]
          when latitude.abs() <= 90 && longitude.abs() <= 180 =>
        (latitude, longitude),
      _ => null,
    };
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final place = _parse(_location.text);
    await ref
        .read(centreRepositoryProvider)
        .updateCentre(
          CentreInfo(
            whatsappPhone: normalizeIraqiPhone(_phone.text),
            addressAr: optionalText(_addressAr),
            addressEn: optionalText(_addressEn),
            latitude: place?.$1,
            longitude: place?.$2,
            loyaltyRequiredCount: int.parse(_count.text),
            deliveryRetentionDays: int.parse(_days.text),
            oilChangeIntervalDays: int.parse(_oilDays.text),
          ),
        );
    ref.invalidate(centreProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          AppTextField(
            controller: _phone,
            label: l10n.whatsappNumber,
            ltr: true,
            keyboardType: TextInputType.phone,
            validator: (value) => normalizeIraqiPhone(value) == null
                ? shared.serverError('invalid_phone')
                : null,
          ),
          AppTextField(
            controller: _addressAr,
            label: l10n.addressAr,
            maxLength: 200,
          ),
          AppTextField(
            controller: _addressEn,
            label: l10n.addressEn,
            maxLength: 200,
            ltr: true,
          ),
          AppTextField(
            controller: _location,
            label: l10n.mapLocation,
            helper: l10n.mapLocationHelp,
            ltr: true,
            validator: (value) =>
                _parse(value) == null ? l10n.mapLocationHelp : null,
          ),
          NumberField(
            controller: _count,
            label: l10n.loyaltyCount,
            min: 1,
            max: 100,
          ),
          NumberField(
            controller: _days,
            label: l10n.retentionDays,
            helper: l10n.retentionHelp,
            max: 365,
          ),
          NumberField(
            controller: _oilDays,
            label: l10n.oilDays,
            helper: l10n.oilDaysHelp,
            min: 7,
            max: 730,
          ),
          ActionButton(
            label: shared.save,
            // Says so only when something was sent.
            onPressed: () async {
              await _save();
              if (context.mounted && _form.currentState!.validate()) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(shared.saved)));
              }
            },
          ),
        ],
      ),
    );
  }
}

class AuditLogScreen extends ConsumerWidget {
  const AuditLogScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: l10n.auditLog,
      maxWidth: 720,
      onRefresh: () => ref.refresh(auditProvider.future),
      children: [
        AsyncView(
          value: ref.watch(auditProvider),
          onRetry: () => ref.invalidate(auditProvider),
          builder: (entries) => entries.isEmpty
              ? Text(l10n.noneInPeriod)
              : PaddedCard(
                  children: [
                    for (final entry in entries)
                      InfoRow(
                        label:
                            '${l10n.auditAction(entry.action)}: '
                            '${l10n.auditEntity(entry.entityType)}',
                        value: context.formatDateTime(entry.createdAt),
                      ),
                  ],
                ),
        ),
      ],
    );
  }
}
