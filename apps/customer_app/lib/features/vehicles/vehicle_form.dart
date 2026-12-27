import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';

class VehiclePhoto extends ConsumerWidget {
  const VehiclePhoto(this.path, {super.key});

  final String? path;

  @override
  Widget build(BuildContext context, WidgetRef ref) => BrandImage(
    url: path == null ? null : ref.watch(vehiclePhotoProvider(path!)).value,
    // The link is signed anew each time; the picture is the same.
    cacheKey: path,
    icon: Icons.directions_car_outlined,
  );
}

class VehicleForm extends ConsumerStatefulWidget {
  const VehicleForm({this.vehicle, super.key});

  /// Null to add a new one.
  final Vehicle? vehicle;

  @override
  ConsumerState<VehicleForm> createState() => _VehicleFormState();
}

class _VehicleFormState extends ConsumerState<VehicleForm> {
  /// Chosen when the make or model is not in the list.
  static const _other = 'other';

  final _form = GlobalKey<FormState>();
  late String? _makeId = _initial(
    widget.vehicle?.makeId,
    widget.vehicle?.otherMake,
  );
  late String? _modelId = _initial(
    widget.vehicle?.modelId,
    widget.vehicle?.otherModel,
  );
  late int? _year = widget.vehicle?.year;
  late final _otherMake = TextEditingController(
    text: widget.vehicle?.otherMake,
  );
  late final _otherModel = TextEditingController(
    text: widget.vehicle?.otherModel,
  );
  late final _plate = TextEditingController(text: widget.vehicle?.plateNumber);
  Photo? _newPhoto;
  bool _removePhoto = false;

  static String? _initial(String? id, String? typed) =>
      id ?? (typed == null ? null : _other);

  @override
  void dispose() {
    _otherMake.dispose();
    _otherModel.dispose();
    _plate.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final photo = await ref.read(deviceServicesProvider).pickPhoto();
    if (photo != null && mounted) {
      setState(() {
        _newPhoto = photo;
        _removePhoto = false;
      });
    }
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final auth = ref.read(authRepositoryProvider);
    final customers = ref.read(customerRepositoryProvider);
    final oldPath = widget.vehicle?.imagePath;
    final newPath = _newPhoto == null
        ? null
        : await auth.uploadVehiclePhoto(_newPhoto!);
    final listedMake = _makeId != _other;
    final listedModel = listedMake && _modelId != _other;
    final draft = VehicleDraft(
      makeId: listedMake ? _makeId : null,
      otherMake: listedMake ? null : _otherMake.text.trim(),
      modelId: listedModel ? _modelId : null,
      otherModel: listedModel ? null : _otherModel.text.trim(),
      year: _year!,
      plateNumber: _plate.text.trim(),
      imagePath: newPath ?? (_removePhoto ? null : oldPath),
    );
    try {
      if (widget.vehicle case final vehicle?) {
        await customers.updateVehicle(vehicle.id, draft);
      } else {
        await customers.addVehicle(draft);
      }
    } on Object {
      if (newPath != null) await auth.removeVehiclePhoto(newPath);
      rethrow;
    }
    if (oldPath != null && oldPath != draft.imagePath) {
      await auth.removeVehiclePhoto(oldPath);
    }
    ref.invalidate(vehiclesProvider);
    if (!mounted) return;
    // Returns to the booking form when it was opened from there.
    widget.vehicle == null && context.canPop()
        ? context.pop()
        : context.go(Routes.vehicles);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final shared = SharedL10n.of(context);
    final makes = ref.watch(vehicleMakesProvider).value ?? const [];
    final models = [
      for (final model
          in ref.watch(vehicleModelsProvider).value ?? <VehicleModel>[])
        if (model.makeId == _makeId) model,
    ];
    final typedModel = _makeId == _other || _modelId == _other;
    final thisYear = baghdadToday().year;
    String? chosen(Object? value) =>
        value == null ? shared.fieldRequired : null;

    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          DropdownButtonFormField<String>(
            // Rebuilt when the list arrives, or the saved value has no item.
            key: ValueKey(('make', makes.length)),
            initialValue: _makeId == _other || makes.any((m) => m.id == _makeId)
                ? _makeId
                : null,
            isExpanded: true,
            menuMaxHeight: 400,
            decoration: InputDecoration(labelText: l10n.make),
            items: [
              for (final make in makes)
                DropdownMenuItem(
                  value: make.id,
                  child: Text(context.pick(make.nameAr, make.nameEn)),
                ),
              DropdownMenuItem(value: _other, child: Text(l10n.other)),
            ],
            onChanged: (id) => setState(() {
              _makeId = id;
              _modelId = null;
            }),
            validator: chosen,
          ),
          if (_makeId == _other)
            AppTextField(
              controller: _otherMake,
              label: l10n.makeName,
              required: true,
              maxLength: 40,
            )
          else if (_makeId != null)
            DropdownButtonFormField<String>(
              key: ValueKey(('model', _makeId, models.length)),
              initialValue:
                  _modelId == _other || models.any((m) => m.id == _modelId)
                  ? _modelId
                  : null,
              isExpanded: true,
              menuMaxHeight: 400,
              decoration: InputDecoration(labelText: l10n.model),
              items: [
                for (final model in models)
                  DropdownMenuItem(
                    value: model.id,
                    child: Text(context.pick(model.nameAr, model.nameEn)),
                  ),
                DropdownMenuItem(value: _other, child: Text(l10n.other)),
              ],
              onChanged: (id) => setState(() => _modelId = id),
              validator: chosen,
            ),
          if (typedModel)
            AppTextField(
              controller: _otherModel,
              label: l10n.modelName,
              required: true,
              maxLength: 40,
            ),
          DropdownButtonFormField<int>(
            initialValue: _year,
            menuMaxHeight: 400,
            decoration: InputDecoration(labelText: l10n.year),
            items: [
              for (var year = thisYear + 1; year >= 1950; year--)
                DropdownMenuItem(value: year, child: Text('$year')),
            ],
            onChanged: (year) => setState(() => _year = year),
            validator: chosen,
          ),
          AppTextField(
            controller: _plate,
            label: l10n.plate,
            required: true,
            maxLength: 20,
          ),
          _photoSection(l10n),
          ActionButton(label: shared.save, onPressed: _save),
        ],
      ),
    );
  }

  Widget _photoSection(CustomerL10n l10n) {
    final savedPath = _removePhoto ? null : widget.vehicle?.imagePath;
    final hasPhoto = _newPhoto != null || savedPath != null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.sm,
      children: [
        if (hasPhoto)
          ClipRRect(
            borderRadius: Radii.card,
            child: SizedBox(
              height: 200,
              child: _newPhoto == null
                  ? VehiclePhoto(savedPath)
                  : Image.memory(
                      _newPhoto!.bytes,
                      fit: BoxFit.cover,
                      semanticLabel: l10n.photo,
                    ),
            ),
          ),
        Wrap(
          spacing: Spacing.sm,
          children: [
            ActionButton(
              label: l10n.choosePhoto,
              icon: Icons.add_a_photo_outlined,
              style: ActionStyle.outlined,
              onPressed: _pickPhoto,
            ),
            if (hasPhoto)
              TextButton(
                onPressed: () => setState(() {
                  _newPhoto = null;
                  _removePhoto = true;
                }),
                child: Text(l10n.removePhoto),
              ),
          ],
        ),
      ],
    );
  }
}
