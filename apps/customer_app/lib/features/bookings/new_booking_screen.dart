import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class NewBookingScreen extends ConsumerWidget {
  const NewBookingScreen({this.serviceId, super.key});

  final String? serviceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // All four are needed before the form makes sense.
    final needed = [
      servicesProvider,
      bookingSettingsProvider,
      businessHoursProvider,
      vehiclesProvider,
    ];
    final values = [for (final provider in needed) ref.watch(provider)];
    return PageFrame(
      title: CustomerL10n.of(context).newBooking,
      maxWidth: 720,
      children: [
        AccountOnly(
          child: AsyncView(
            value:
                values.where((v) => !v.hasValue).firstOrNull ??
                const AsyncData<Object?>(true),
            onRetry: () {
              for (final (index, provider) in needed.indexed) {
                if (values[index].hasError) ref.invalidate(provider);
              }
            },
            builder: (_) => _Form(serviceId: serviceId),
          ),
        ),
      ],
    );
  }
}

class _Form extends ConsumerStatefulWidget {
  const _Form({this.serviceId});

  final String? serviceId;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  final _requestId = RequestId();
  final _note = TextEditingController();
  late final Set<String> _services = {?widget.serviceId};
  String? _vehicleId;
  DateTime? _day;
  DateTime? _slot;
  bool _useReward = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _send(String vehicleId, bool useReward) async {
    final services = _services.toList()..sort();
    final note = _note.text.trim();
    final String id;
    try {
      id = await ref
          .read(bookingRepositoryProvider)
          .create(
            requestId: _requestId.forContent([
              vehicleId,
              services,
              _slot!.toIso8601String(),
              useReward,
              note,
            ]),
            vehicleId: vehicleId,
            serviceIds: services,
            startsAt: _slot!,
            useReward: useReward,
            note: note,
          );
    } on RejectedFailure catch (failure) {
      if (failure.code == 'slot_unavailable' && mounted) {
        setState(() => _slot = null);
        ref.invalidate(slotsProvider);
      }
      rethrow;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(CustomerL10n.of(context).bookingSent)),
    );
    ref.invalidate(bookingsProvider);
    context.go(Routes.booking(id));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final shared = SharedL10n.of(context);
    final services = [
      for (final service in ref.watch(servicesProvider).requireValue)
        if (service.isBookable) service,
    ];
    final vehicles = ref.watch(vehiclesProvider).requireValue;
    final settings = ref.watch(bookingSettingsProvider).requireValue;
    final openDays = {
      for (final hours in ref.watch(businessHoursProvider).requireValue)
        hours.weekday,
    };
    final rewards = ref.watch(loyaltyProvider).value?.availableRewards ?? 0;

    final chosen = services.where((s) => _services.contains(s.id)).toList();
    final vehicleId =
        vehicles.any((v) => v.id == _vehicleId) || vehicles.isEmpty
        ? _vehicleId
        : vehicles.first.id;
    final canUseReward = rewards > 0 && chosen.any((s) => s.countsForLoyalty);
    final useReward = canUseReward && _useReward;
    final today = baghdadToday();
    final days = [
      for (var i = 0; i <= settings.maxDaysAhead; i++)
        DateTime(today.year, today.month, today.day + i),
    ].where((day) => openDays.contains(day.weekday % 7)).toList();
    final total = chosen.fold(
      0,
      (sum, s) => sum + (useReward && s.countsForLoyalty ? 0 : s.price),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionTitle(l10n.chooseServices),
        if (services.isEmpty) Text(l10n.servicesEmptyMessage),
        Card(
          child: Column(
            children: [
              for (final service in services)
                CheckboxListTile(
                  value: _services.contains(service.id),
                  title: Text(context.pick(service.nameAr, service.nameEn)),
                  subtitle: Text(
                    '${servicePrice(context, service.price, service.priceIsStarting)}'
                    ' · ${shared.minutes(service.durationMinutes)}',
                  ),
                  onChanged: (selected) => setState(() {
                    selected!
                        ? _services.add(service.id)
                        : _services.remove(service.id);
                    // A different length may not fit the chosen time.
                    _slot = null;
                  }),
                ),
            ],
          ),
        ),
        SectionTitle(l10n.chooseVehicle),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            for (final vehicle in vehicles)
              ChoiceChip(
                label: Text(vehicle.title(context)),
                selected: vehicle.id == vehicleId,
                onSelected: (_) => setState(() => _vehicleId = vehicle.id),
              ),
            ActionChip(
              avatar: const Icon(Icons.add),
              label: Text(l10n.addVehicle),
              onPressed: () => context.push(Routes.newVehicle),
            ),
          ],
        ),
        SectionTitle(l10n.chooseDay),
        if (days.isEmpty)
          Text(l10n.noOpenDays)
        else
          SizedBox(
            height: MediaQuery.textScalerOf(context).scale(40) + Spacing.md,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: days.length,
              separatorBuilder: (_, _) => const SizedBox(width: Spacing.sm),
              itemBuilder: (context, index) => ChoiceChip(
                label: Text(context.formatDay(days[index])),
                selected: _day == days[index],
                onSelected: (_) => setState(() {
                  _day = days[index];
                  _slot = null;
                }),
              ),
            ),
          ),
        if (_day case final day? when chosen.isNotEmpty) ...[
          SectionTitle(l10n.chooseTime),
          _Slots(
            slotKey: (
              day: day,
              services: (chosen.map((s) => s.id).toList()..sort()).join(','),
            ),
            selected: _slot,
            onSelected: (slot) => setState(() => _slot = slot),
          ),
        ],
        if (canUseReward)
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.useReward),
            value: _useReward,
            onChanged: (value) => setState(() => _useReward = value),
          ),
        const SizedBox(height: Spacing.lg),
        AppTextField(
          controller: _note,
          label: l10n.noteOptional,
          maxLength: 500,
          maxLines: 3,
        ),
        const SizedBox(height: Spacing.md),
        if (chosen.isNotEmpty)
          PaddedCard(
            children: [
              InfoRow(
                label: l10n.duration,
                value: shared.minutes(
                  chosen.fold(0, (sum, s) => sum + s.durationMinutes),
                ),
              ),
              InfoRow(
                label: l10n.estimatedTotal,
                value: context.money(total),
                emphasized: true,
              ),
            ],
          ),
        const SizedBox(height: Spacing.md),
        ActionButton(
          label: l10n.sendBooking,
          onPressed: _slot == null || vehicleId == null || chosen.isEmpty
              ? null
              : () => _send(vehicleId, useReward),
        ),
      ],
    );
  }
}

class _Slots extends ConsumerWidget {
  const _Slots({
    required this.slotKey,
    required this.selected,
    required this.onSelected,
  });

  final ({DateTime day, String services}) slotKey;
  final DateTime? selected;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncView(
    value: ref.watch(slotsProvider(slotKey)),
    onRetry: () => ref.invalidate(slotsProvider(slotKey)),
    builder: (slots) => slots.isEmpty
        ? Text(CustomerL10n.of(context).noSlots)
        : Wrap(
            spacing: Spacing.sm,
            runSpacing: Spacing.sm,
            children: [
              for (final slot in slots)
                ChoiceChip(
                  label: Text(context.formatTime(slot)),
                  selected: slot == selected,
                  onSelected: (_) => onSelected(slot),
                ),
            ],
          ),
  );
}
