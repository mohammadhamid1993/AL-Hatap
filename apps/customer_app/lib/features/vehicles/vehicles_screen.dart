import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import 'vehicle_form.dart';

class VehiclesScreen extends ConsumerWidget {
  const VehiclesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final add = FilledButton.icon(
      onPressed: () => context.go(Routes.newVehicle),
      icon: const Icon(Icons.add),
      label: Text(l10n.addVehicle),
    );
    return PageFrame(
      title: l10n.vehicles,
      maxWidth: 720,
      onRefresh: () => ref.refresh(vehiclesProvider.future),
      children: [
        AccountOnly(
          child: AsyncView(
            value: ref.watch(vehiclesProvider),
            onRetry: () => ref.invalidate(vehiclesProvider),
            builder: (vehicles) => vehicles.isEmpty
                ? EmptyState(
                    icon: Icons.directions_car_outlined,
                    title: l10n.vehiclesEmptyTitle,
                    message: l10n.vehiclesEmptyMessage,
                    action: add,
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: Spacing.md,
                    children: [
                      for (final vehicle in vehicles)
                        PaddedCard(
                          onTap: () => context.go(Routes.vehicle(vehicle.id)),
                          children: [
                            Row(
                              spacing: Spacing.md,
                              children: [
                                ClipRRect(
                                  borderRadius: Radii.control,
                                  child: SizedBox.square(
                                    dimension: 76,
                                    child: VehiclePhoto(vehicle.imagePath),
                                  ),
                                ),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        vehicle.title(context),
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium,
                                      ),
                                      Text(vehicle.plateNumber),
                                    ],
                                  ),
                                ),
                                const Icon(Icons.chevron_right),
                              ],
                            ),
                          ],
                        ),
                      add,
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

/// Edits a car and lists the work done on it.
class VehicleScreen extends ConsumerWidget {
  const VehicleScreen({required this.id, super.key});

  final String id;

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    Vehicle vehicle,
  ) async {
    final l10n = CustomerL10n.of(context);
    if (!await confirm(
      context,
      title: vehicle.title(context),
      message: l10n.deleteVehicleMessage,
      action: SharedL10n.of(context).delete,
    )) {
      return;
    }
    await ref.read(customerRepositoryProvider).deleteVehicle(id);
    if (vehicle.imagePath case final path?) {
      await ref.read(authRepositoryProvider).removeVehiclePhoto(path);
    }
    ref.invalidate(vehiclesProvider);
    if (context.mounted) context.go(Routes.vehicles);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final records = serviceRecordsProvider(id);
    return PageFrame(
      title: l10n.editVehicle,
      maxWidth: 640,
      children: [
        AccountOnly(
          child: AsyncView(
            value: ref.watch(vehiclesProvider),
            onRetry: () => ref.invalidate(vehiclesProvider),
            builder: (vehicles) {
              final vehicle = vehicles.where((v) => v.id == id).firstOrNull;
              if (vehicle == null) return const NothingHere();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  VehicleForm(vehicle: vehicle),
                  SectionTitle(l10n.serviceHistory),
                  AsyncView(
                    value: ref.watch(records),
                    onRetry: () => ref.invalidate(records),
                    builder: (records) => records.isEmpty
                        ? Text(l10n.serviceHistoryEmpty)
                        : Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            spacing: Spacing.sm,
                            children: [
                              ServiceRecordList(records),
                              OutlinedButton.icon(
                                onPressed: () =>
                                    context.go(Routes.vehicleHistory(id)),
                                icon: const Icon(Icons.picture_as_pdf_outlined),
                                label: Text(l10n.historyOpen),
                              ),
                            ],
                          ),
                  ),
                  const SizedBox(height: Spacing.lg),
                  ActionButton(
                    label: SharedL10n.of(context).delete,
                    style: ActionStyle.destructive,
                    onPressed: () => _delete(context, ref, vehicle),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

class NewVehicleScreen extends StatelessWidget {
  const NewVehicleScreen({super.key});

  @override
  Widget build(BuildContext context) => PageFrame(
    title: CustomerL10n.of(context).addVehicle,
    maxWidth: 640,
    children: const [AccountOnly(child: VehicleForm())],
  );
}

class ServiceRecordList extends StatelessWidget {
  const ServiceRecordList(this.records, {super.key});

  final List<ServiceRecord> records;

  @override
  Widget build(BuildContext context) => PaddedCard(
    children: [
      for (final record in records)
        InfoRow(
          label:
              '${context.pick(record.nameAr, record.nameEn)}\n'
              '${context.formatDate(record.performedAt)}',
          value: record.amountPaid == 0
              ? SharedL10n.of(context).free
              : context.money(record.amountPaid),
        ),
    ],
  );
}
