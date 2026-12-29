import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import 'invite.dart';

/// Makes an account for someone at the centre, with their car and what was done
/// for it, and sends them the link that opens it.
class NewCustomerScreen extends ConsumerStatefulWidget {
  const NewCustomerScreen({super.key});

  @override
  ConsumerState<NewCustomerScreen> createState() => _NewCustomerScreenState();
}

class _NewCustomerScreenState extends ConsumerState<NewCustomerScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _amount = TextEditingController();
  final _car = GlobalKey<VehicleFieldsState>();
  final _requestId = RequestId();
  bool _withCar = true;
  bool _withService = false;
  String? _serviceId;

  // What is done already, so that trying again goes on from there.
  String? _customerId;
  bool _carAdded = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _amount.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final operations = ref.read(operationsRepositoryProvider);
    if (_customerId == null) {
      final created = await _create();
      if (created == null || !mounted) return;
      setState(() => _customerId = created);
    }
    final id = _customerId!;
    if (_withCar && !_carAdded) {
      await operations.addVehicle(id, _car.currentState!.draft);
      if (!mounted) return;
      setState(() => _carAdded = true);
    }
    if (_withService) {
      final vehicleId = _withCar
          ? (await operations.vehiclesOf(id)).lastOrNull?.id
          : null;
      final paid = int.parse(_amount.text);
      await operations.recordVisit(
        requestId: _requestId.forContent([_serviceId, vehicleId, paid]),
        profileId: id,
        serviceId: _serviceId!,
        amountPaid: paid,
        vehicleId: vehicleId,
        useReward: false,
        // Someone new has none.
        ignoreReward: true,
      );
    }
    ref
      ..invalidate(customersProvider)
      ..invalidate(dashboardProvider);
    final code = await operations.invite(id);
    if (!mounted) return;
    await showInvitation(context, ref, code: code, name: _name.text.trim());
    if (mounted) context.goInstead(Routes.customer(id));
  }

  /// A phone that is known already is only used again when the person insists.
  /// Null when an existing customer was opened instead, or nothing was chosen.
  Future<String?> _create() async {
    final l10n = AdminL10n.of(context);
    final operations = ref.read(operationsRepositoryProvider);
    try {
      return await operations.createCustomer(
        name: _name.text.trim(),
        phone: _phone.text,
      );
    } on RejectedFailure catch (failure) {
      final existing = switch (failure.detail) {
        {'profile_id': final String id} => id,
        _ => null,
      };
      if (existing == null || !mounted) rethrow;
      final hasAccount = failure.code == 'account_exists';
      final open = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(l10n.customerExists),
          content: Text(
            hasAccount ? l10n.accountExistsMessage : l10n.customerExistsMessage,
          ),
          actions: [
            if (hasAccount)
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(l10n.createAnyway),
              ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.openCustomer),
            ),
          ],
        ),
      );
      if (open == null || !mounted) return null;
      if (open) {
        context.goInstead(Routes.customer(existing));
        return null;
      }
      return operations.createCustomer(
        name: _name.text.trim(),
        phone: _phone.text,
        allowExisting: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final services = [
      for (final service
          in ref.watch(panelServicesProvider).value ?? const <CarService>[])
        if (service.isActive) service,
    ];
    final created = _customerId != null;
    return PageFrame(
      title: l10n.newCustomer,
      maxWidth: 640,
      children: [
        UnsavedForm(
          formKey: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: Spacing.md,
            children: [
              Text(l10n.newCustomerNote),
              if (created)
                Text(l10n.customerCreated)
              else ...[
                AppTextField(
                  controller: _name,
                  label: l10n.fullName,
                  required: true,
                  maxLength: 80,
                ),
                PhoneField(controller: _phone),
              ],
              if (!_carAdded) ...[
                Toggle(
                  label: l10n.withCar,
                  value: _withCar,
                  onChanged: (value) => setState(() => _withCar = value),
                ),
                if (_withCar) VehicleFields(key: _car),
              ],
              Toggle(
                label: l10n.withService,
                value: _withService,
                onChanged: (value) => setState(() => _withService = value),
              ),
              if (_withService) ...[
                DropdownButtonFormField<String>(
                  key: ValueKey(services.map((s) => s.id).join()),
                  isExpanded: true,
                  initialValue: services.any((s) => s.id == _serviceId)
                      ? _serviceId
                      : null,
                  decoration: InputDecoration(labelText: l10n.service),
                  items: [
                    for (final service in services)
                      DropdownMenuItem(
                        value: service.id,
                        child: Text(
                          context.pick(service.nameAr, service.nameEn),
                        ),
                      ),
                  ],
                  onChanged: (value) => setState(() {
                    _serviceId = value;
                    final chosen = services.firstWhere((s) => s.id == value);
                    _amount.text = '${chosen.price}';
                  }),
                  validator: (value) =>
                      value == null ? shared.fieldRequired : null,
                ),
                NumberField(controller: _amount, label: l10n.amountPaid),
              ],
              ActionButton(
                label: l10n.createAndSend,
                icon: Icons.chat_outlined,
                onPressed: _save,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
