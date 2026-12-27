import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class DeliverySettingsScreen extends ConsumerWidget {
  const DeliverySettingsScreen({super.key});

  Future<void> _editFee(
    BuildContext context,
    WidgetRef ref,
    DeliverySettings settings,
  ) async {
    final l10n = AdminL10n.of(context);
    final fee = TextEditingController(text: '${settings.defaultFee}');
    final saved = await showFormDialog(
      context,
      title: l10n.defaultFee,
      fields: (_, _) => [NumberField(controller: fee, label: l10n.defaultFee)],
      onSave: () => ref
          .read(centreRepositoryProvider)
          .updateDelivery(settings.copyWith(defaultFee: int.parse(fee.text))),
    );
    if (saved) ref.invalidate(deliverySettingsProvider);
  }

  Future<void> _editGovernorate(
    BuildContext context,
    WidgetRef ref,
    Governorate governorate,
  ) async {
    final l10n = AdminL10n.of(context);
    final fee = TextEditingController(
      text: governorate.feeOverride?.toString(),
    );
    var enabled = governorate.isEnabled;
    final saved = await showFormDialog(
      context,
      title: context.pick(governorate.nameAr, governorate.nameEn),
      fields: (_, setState) => [
        Toggle(
          label: l10n.deliverHere,
          value: enabled,
          onChanged: (value) => setState(() => enabled = value),
        ),
        NumberField(
          controller: fee,
          label: l10n.specialFee,
          helper: l10n.emptyMeansDefault,
          required: false,
        ),
      ],
      onSave: () => ref
          .read(centreRepositoryProvider)
          .updateGovernorate(
            governorate.id,
            fee: int.tryParse(fee.text),
            isEnabled: enabled,
          ),
    );
    if (saved) ref.invalidate(panelGovernoratesProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return PageFrame(
      title: l10n.delivery,
      maxWidth: 640,
      children: [
        AsyncView(
          value: ref.watch(deliverySettingsProvider),
          onRetry: () => ref.invalidate(deliverySettingsProvider),
          builder: (settings) => Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: Text(l10n.deliveryAvailable),
                  value: settings.isEnabled,
                  onChanged: (value) => runAction(context, () async {
                    await ref
                        .read(centreRepositoryProvider)
                        .updateDelivery(settings.copyWith(isEnabled: value));
                    ref.invalidate(deliverySettingsProvider);
                  }),
                ),
                ListTile(
                  title: Text(l10n.defaultFee),
                  subtitle: Text(context.money(settings.defaultFee)),
                  trailing: const Icon(Icons.edit_outlined),
                  onTap: () => _editFee(context, ref, settings),
                ),
              ],
            ),
          ),
        ),
        SectionTitle(l10n.governorates),
        AsyncView(
          value: ref.watch(panelGovernoratesProvider),
          onRetry: () => ref.invalidate(panelGovernoratesProvider),
          builder: (governorates) => Card(
            child: Column(
              children: [
                for (final governorate in governorates)
                  ListTile(
                    title: Text(
                      context.pick(governorate.nameAr, governorate.nameEn),
                    ),
                    subtitle: Text(
                      !governorate.isEnabled
                          ? l10n.noDeliveryHere
                          : governorate.feeOverride == null
                          ? l10n.defaultFee
                          : context.money(governorate.feeOverride!),
                    ),
                    trailing: const Icon(Icons.edit_outlined),
                    onTap: () => _editGovernorate(context, ref, governorate),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// The makes and models customers choose their car from.
class VehicleNamesScreen extends ConsumerWidget {
  const VehicleNamesScreen({super.key});

  Future<void> _add(
    BuildContext context,
    WidgetRef ref, [
    VehicleMake? make,
  ]) async {
    final l10n = AdminL10n.of(context);
    final nameAr = TextEditingController();
    final nameEn = TextEditingController();
    final saved = await showFormDialog(
      context,
      title: make == null
          ? l10n.addMake
          : '${l10n.addModel}: ${context.pick(make.nameAr, make.nameEn)}',
      fields: (_, _) => [
        AppTextField(controller: nameAr, label: l10n.nameAr, required: true),
        AppTextField(
          controller: nameEn,
          label: l10n.nameEn,
          required: true,
          ltr: true,
        ),
      ],
      onSave: () => ref
          .read(panelCatalogRepositoryProvider)
          .addVehicleName(
            makeId: make?.id,
            nameAr: nameAr.text.trim(),
            nameEn: nameEn.text.trim(),
          ),
    );
    if (saved) _changed(ref);
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref, {
    required String id,
    required String name,
    required bool isMake,
  }) async {
    final l10n = AdminL10n.of(context);
    if (!await confirm(
          context,
          title: name,
          message: isMake ? l10n.deleteMakeMessage : l10n.deleteForever,
          action: SharedL10n.of(context).delete,
        ) ||
        !context.mounted) {
      return;
    }
    await runAction(context, () async {
      await ref
          .read(panelCatalogRepositoryProvider)
          .deleteVehicleName(id: id, isMake: isMake);
      _changed(ref);
    });
  }

  void _changed(WidgetRef ref) => ref
    ..invalidate(panelMakesProvider)
    ..invalidate(panelModelsProvider)
    ..invalidate(vehicleMakesProvider)
    ..invalidate(vehicleModelsProvider);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final models = ref.watch(panelModelsProvider).value ?? const [];
    return PageFrame(
      title: l10n.vehicleNames,
      maxWidth: 640,
      actions: [
        FilledButton.icon(
          onPressed: () => _add(context, ref),
          icon: const Icon(Icons.add),
          label: Text(l10n.addMake),
        ),
      ],
      children: [
        AsyncView(
          value: ref.watch(panelMakesProvider),
          onRetry: () => ref.invalidate(panelMakesProvider),
          builder: (makes) => Card(
            child: Column(
              children: [
                for (final make in makes)
                  ExpansionTile(
                    title: Text('${make.nameAr} · ${make.nameEn}'),
                    childrenPadding: const EdgeInsetsDirectional.only(
                      start: Spacing.md,
                    ),
                    children: [
                      for (final model in models)
                        if (model.makeId == make.id)
                          ListTile(
                            title: Text('${model.nameAr} · ${model.nameEn}'),
                            trailing: IconButton(
                              onPressed: () => _delete(
                                context,
                                ref,
                                id: model.id,
                                name: model.nameAr,
                                isMake: false,
                              ),
                              tooltip: shared.delete,
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ),
                      Wrap(
                        spacing: Spacing.sm,
                        children: [
                          TextButton(
                            onPressed: () => _add(context, ref, make),
                            child: Text(l10n.addModel),
                          ),
                          TextButton(
                            onPressed: () => _delete(
                              context,
                              ref,
                              id: make.id,
                              name: make.nameAr,
                              isMake: true,
                            ),
                            child: Text(l10n.deleteMake),
                          ),
                        ],
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
