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
import '../bookings/booking_card.dart';
import '../bookings/booking_screen.dart' show CustomerCard;
import '../orders/order_card.dart';
import 'customers_screen.dart' show CustomerChips;
import 'invite.dart';

class CustomerScreen extends ConsumerWidget {
  const CustomerScreen({required this.id, super.key});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final customer = ref.watch(customerProvider(id));
    return PageFrame(
      title: customer.value?.fullName ?? l10n.customer,
      maxWidth: 840,
      onRefresh: () async {
        ref
          ..invalidate(customerVehiclesProvider(id))
          ..invalidate(customerBookingsProvider(id))
          ..invalidate(customerOrdersProvider(id))
          ..invalidate(customerRecordsProvider(id))
          ..invalidate(customerLoyaltyProvider(id))
          ..invalidate(customerProvider(id));
        await ref.read(customerProvider(id).future);
      },
      children: [
        if (customer.hasValue && customer.value == null)
          const NothingHere()
        else
          AsyncView(
            value: customer,
            onRetry: () => ref.invalidate(customerProvider(id)),
            builder: (customer) => _Details(customer!),
          ),
      ],
    );
  }
}

class _Details extends ConsumerWidget {
  const _Details(this.customer);

  final Profile customer;

  String get _id => customer.id;

  Future<void> _recordVisit(BuildContext context, WidgetRef ref) async {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final services = [
      for (final service in await ref.read(panelServicesProvider.future))
        if (service.isActive) service,
    ];
    final vehicles = await ref.read(customerVehiclesProvider(_id).future);
    if (!context.mounted) return;
    final requestId = RequestId();
    final amount = TextEditingController();
    CarService? service;
    String? vehicleId;
    var useReward = false;
    final saved = await showFormDialog(
      context,
      title: l10n.recordVisit,
      fields: (context, setState) => [
        DropdownButtonFormField<CarService>(
          isExpanded: true,
          decoration: InputDecoration(labelText: l10n.service),
          items: [
            for (final service in services)
              DropdownMenuItem(
                value: service,
                child: Text(context.pick(service.nameAr, service.nameEn)),
              ),
          ],
          onChanged: (value) => setState(() {
            service = value;
            amount.text = '${value!.price}';
            useReward = useReward && value.countsForLoyalty;
          }),
          validator: (value) => value == null ? shared.fieldRequired : null,
        ),
        if (vehicles.isNotEmpty)
          DropdownButtonFormField<String?>(
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.vehicleOptional),
            items: [
              DropdownMenuItem(child: Text(l10n.none)),
              for (final vehicle in vehicles)
                DropdownMenuItem(
                  value: vehicle.id,
                  child: Text(vehicle.title(context)),
                ),
            ],
            onChanged: (value) => vehicleId = value,
          ),
        if (service?.countsForLoyalty ?? false)
          Toggle(
            label: l10n.rewardUse,
            value: useReward,
            onChanged: (value) => setState(() => useReward = value),
          ),
        if (!useReward) NumberField(controller: amount, label: l10n.amountPaid),
      ],
      onSave: () => withReward(
        context,
        useReward: useReward,
        send: ({required use, required ignore}) {
          final paid = use ? 0 : int.parse(amount.text);
          return ref
              .read(operationsRepositoryProvider)
              .recordVisit(
                requestId: requestId.forContent([
                  service!.id,
                  vehicleId,
                  paid,
                  use,
                  ignore,
                ]),
                profileId: _id,
                serviceId: service!.id,
                amountPaid: paid,
                vehicleId: vehicleId,
                useReward: use,
                ignoreReward: ignore,
              );
        },
      ),
    );
    if (saved) _historyChanged(ref);
  }

  void _historyChanged(WidgetRef ref) => ref
    ..invalidate(customerRecordsProvider(_id))
    ..invalidate(customerLoyaltyProvider(_id))
    ..invalidate(dashboardProvider);

  Future<void> _addVehicle(BuildContext context, WidgetRef ref) async {
    final fields = GlobalKey<VehicleFieldsState>();
    final saved = await showFormDialog(
      context,
      title: AdminL10n.of(context).addVehicle,
      fields: (_, _) => [VehicleFields(key: fields)],
      onSave: () => ref
          .read(operationsRepositoryProvider)
          .addVehicle(_id, fields.currentState!.draft),
    );
    if (saved) ref.invalidate(customerVehiclesProvider(_id));
  }

  Future<void> _invite(BuildContext context, WidgetRef ref) async {
    final code = await ref.read(operationsRepositoryProvider).invite(_id);
    if (!context.mounted) return;
    await showInvitation(
      context,
      ref,
      code: code,
      name: customer.fullName ?? '',
    );
  }

  Future<void> _block(BuildContext context, WidgetRef ref) async {
    final l10n = AdminL10n.of(context);
    final block = !customer.isBlocked;
    if (block &&
        !await confirm(
          context,
          title: l10n.block,
          message: l10n.blockMessage,
          action: l10n.block,
        )) {
      return;
    }
    await ref
        .read(operationsRepositoryProvider)
        .setBlocked(_id, blocked: block);
    ref
      ..invalidate(customerProvider(_id))
      ..invalidate(customersProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    final loyalty = customerLoyaltyProvider(_id);
    final vehicles = customerVehiclesProvider(_id);
    final records = customerRecordsProvider(_id);
    final bookings = customerBookingsProvider(_id);
    final orders = customerOrdersProvider(_id);

    Widget section<T>(
      String title,
      FutureProvider<List<T>> provider,
      String empty,
      Widget Function(T item) item, {
      Widget? action,
    }) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(title, action: action),
        AsyncView(
          value: ref.watch(provider),
          onRetry: () => ref.invalidate(provider),
          builder: (items) => items.isEmpty
              ? Text(empty)
              : ResponsiveGrid(
                  minItemWidth: 300,
                  children: [for (final value in items) item(value)],
                ),
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomerChips(customer),
        const SizedBox(height: Spacing.sm),
        CustomerCard(
          profileId: null,
          name: customer.fullName,
          phone: customer.phone,
          message: l10n.greeting(customer.fullName ?? ''),
        ),
        const SizedBox(height: Spacing.md),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            ActionButton(
              label: l10n.recordVisit,
              icon: Icons.oil_barrel_outlined,
              onPressed: () => _recordVisit(context, ref),
            ),
            if (customer.userId == null)
              ActionButton(
                label: l10n.invite,
                icon: Icons.mark_email_read_outlined,
                style: ActionStyle.outlined,
                onPressed: () => _invite(context, ref),
              )
            else if (ref.may(StaffArea.offers))
              OutlinedButton.icon(
                onPressed: () => context.go(Routes.newBroadcast(customer: _id)),
                icon: const Icon(Icons.notifications_outlined),
                label: Text(l10n.sendMessage),
              ),
          ],
        ),
        SectionTitle(l10n.loyalty),
        AsyncView(
          value: ref.watch(loyalty),
          onRetry: () => ref.invalidate(loyalty),
          builder: (status) => PaddedCard(
            children: [
              InfoRow(
                label: l10n.level,
                value: switch (levelAt(
                  ref.watch(levelsProvider).value ?? const [],
                  customer.visits,
                ).now) {
                  final level? =>
                    '${l10n.levelName(level.id.name)} (${customer.visits})',
                  null => '${customer.visits}',
                },
              ),
              InfoRow(
                label: l10n.punches,
                value: '\u2066${status.punches} / ${status.target}\u2069',
              ),
              InfoRow(
                label: l10n.rewardsAvailable,
                value: '${status.availableRewards}',
                emphasized: status.availableRewards > 0,
              ),
            ],
          ),
        ),
        section(
          l10n.vehicles,
          vehicles,
          l10n.noVehicles,
          (vehicle) => PaddedCard(
            children: [
              Text(
                vehicle.title(context),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              Text(vehicle.plateNumber),
            ],
          ),
          action: TextButton(
            onPressed: () => _addVehicle(context, ref),
            child: Text(shared.add),
          ),
        ),
        section(
          l10n.serviceHistory,
          records,
          l10n.noRecords,
          (record) => _RecordCard(
            record,
            onVoid: () async {
              if (await askReason(
                context,
                title: l10n.voidRecord,
                onSubmit: (reason) => ref
                    .read(operationsRepositoryProvider)
                    .voidRecord(record.id, reason),
              )) {
                _historyChanged(ref);
              }
            },
          ),
        ),
        section(
          l10n.bookings,
          bookings,
          l10n.noBookings,
          (booking) => BookingCard(booking, showsButtons: false),
        ),
        section(l10n.orders, orders, l10n.noOrders, OrderCard.new),
        const SizedBox(height: Spacing.lg),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            if (customer.userId != null)
              ActionButton(
                label: customer.isBlocked ? l10n.unblock : l10n.block,
                style: ActionStyle.outlined,
                onPressed: () => _block(context, ref),
              ),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              onPressed: () async {
                if (await askReason(
                  context,
                  title: l10n.deleteCustomer,
                  onSubmit: (reason) => ref
                      .read(operationsRepositoryProvider)
                      .deleteCustomer(_id, reason),
                )) {
                  ref.invalidate(customersProvider);
                  if (context.mounted) context.goInstead(Routes.customers);
                }
              },
              child: Text(l10n.deleteCustomer),
            ),
          ],
        ),
      ],
    );
  }
}

class _RecordCard extends StatelessWidget {
  const _RecordCard(this.record, {required this.onVoid});

  final ServiceRecord record;
  final VoidCallback onVoid;

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    final voided = record.voidedAt != null;
    return PaddedCard(
      children: [
        Text(
          context.pick(record.nameAr, record.nameEn),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            decoration: voided ? TextDecoration.lineThrough : null,
          ),
        ),
        Text(context.formatDateTime(record.performedAt)),
        if (record.vehicle case final vehicle?) Text(vehicle.title(context)),
        Text(
          record.amountPaid == 0
              ? SharedL10n.of(context).free
              : context.money(record.amountPaid),
        ),
        if (voided)
          Text('${l10n.voided}: ${record.voidReason ?? ''}')
        else
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton(onPressed: onVoid, child: Text(l10n.voidRecord)),
          ),
      ],
    );
  }
}
