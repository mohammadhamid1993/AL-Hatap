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
  final _form = GlobalKey<FormState>();
  final _fields = GlobalKey<VehicleFieldsState>();
  Photo? _newPhoto;
  bool _removePhoto = false;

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
    final fields = _fields.currentState!.draft;
    final auth = ref.read(authRepositoryProvider);
    final customers = ref.read(customerRepositoryProvider);
    final oldPath = widget.vehicle?.imagePath;
    final newPath = _newPhoto == null
        ? null
        : await auth.uploadVehiclePhoto(_newPhoto!);
    final draft = fields.copyWith(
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
  Widget build(BuildContext context) => Form(
    key: _form,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: Spacing.md,
      children: [
        VehicleFields(key: _fields, vehicle: widget.vehicle),
        _photoSection(CustomerL10n.of(context)),
        ActionButton(label: SharedL10n.of(context).save, onPressed: _save),
      ],
    ),
  );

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
