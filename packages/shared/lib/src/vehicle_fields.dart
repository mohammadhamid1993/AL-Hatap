import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';

import '../l10n/shared_l10n.dart';
import 'async_widgets.dart';
import 'fields.dart';
import 'formatting.dart';
import 'providers.dart';

/// Make, model, year and plate of a car, for use inside a [Form]. Read
/// [VehicleFieldsState.draft] through a key once the form is valid.
class VehicleFields extends ConsumerStatefulWidget {
  const VehicleFields({this.vehicle, super.key});

  final Vehicle? vehicle;

  @override
  ConsumerState<VehicleFields> createState() => VehicleFieldsState();
}

class VehicleFieldsState extends ConsumerState<VehicleFields> {
  /// Chosen when the make or model is not in the list.
  static const _other = 'other';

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

  static String? _initial(String? id, String? typed) =>
      id ?? (typed == null ? null : _other);

  bool get _typedModel => _makeId == _other || _modelId == _other;

  /// Only after the form was found valid.
  VehicleDraft get draft => VehicleDraft(
    makeId: _makeId == _other ? null : _makeId,
    otherMake: _makeId == _other ? _otherMake.text.trim() : null,
    modelId: _typedModel ? null : _modelId,
    otherModel: _typedModel ? _otherModel.text.trim() : null,
    year: _year!,
    plateNumber: _plate.text.trim(),
  );

  @override
  void dispose() {
    _otherMake.dispose();
    _otherModel.dispose();
    _plate.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = SharedL10n.of(context);
    final makes = ref.watch(vehicleMakesProvider).value ?? const [];
    final models = [
      for (final model
          in ref.watch(vehicleModelsProvider).value ?? <VehicleModel>[])
        if (model.makeId == _makeId) model,
    ];
    final thisYear = baghdadToday().year;
    String? chosen(Object? value) => value == null ? l10n.fieldRequired : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        // Without the lists everything would have to be typed by hand.
        if ([
              ref.watch(vehicleMakesProvider),
              ref.watch(vehicleModelsProvider),
            ].where((list) => list.hasError && !list.hasValue).firstOrNull
            case AsyncValue(:final error?))
          ErrorNotice(
            error: error,
            onRetry: () => ref
              ..invalidate(vehicleMakesProvider)
              ..invalidate(vehicleModelsProvider),
          ),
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
        if (_typedModel)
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
      ],
    );
  }
}
