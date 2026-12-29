import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../routes.dart';
import '../../sound/sounds.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import 'time_picker.dart';

class NewBookingScreen extends ConsumerWidget {
  const NewBookingScreen({
    this.serviceIds = const [],
    this.vehicleId,
    super.key,
  });

  /// Chosen before the page opened.
  final List<String> serviceIds;
  final String? vehicleId;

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
    if (ref.watch(userIdProvider) != null &&
        values.every((value) => value.hasValue)) {
      return _Form(serviceIds: serviceIds, vehicleId: vehicleId);
    }
    return PageFrame(
      title: CustomerL10n.of(context).newBooking,
      maxWidth: 720,
      children: [
        AccountOnly(
          child: AsyncView(
            value:
                values.where((v) => !v.hasValue).firstOrNull ??
                const AsyncLoading<Object?>(),
            onRetry: () {
              for (final (index, provider) in needed.indexed) {
                if (values[index].hasError) ref.invalidate(provider);
              }
            },
            builder: (_) => const SizedBox.shrink(),
          ),
        ),
      ],
    );
  }
}

class _Form extends ConsumerStatefulWidget {
  const _Form({required this.serviceIds, required this.vehicleId});

  final List<String> serviceIds;
  final String? vehicleId;

  @override
  ConsumerState<_Form> createState() => _FormState();
}

class _FormState extends ConsumerState<_Form> {
  final _requestId = RequestId();
  final _note = TextEditingController();
  late final Set<String> _services = {...widget.serviceIds};
  late String? _vehicleId = widget.vehicleId;

  /// Null until the person picks one. The nearest is offered before that.
  DateTime? _slot;

  /// Every service to choose from, instead of only the chosen ones.
  late bool _choosing = _services.isEmpty;

  /// Any day, instead of only the nearest times.
  bool _otherTime = false;
  bool _useReward = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _send(
    List<String> services,
    String vehicleId,
    DateTime slot,
    bool useReward,
  ) async {
    final note = _note.text.trim();
    final String id;
    try {
      id = await ref
          .read(bookingRepositoryProvider)
          .create(
            requestId: _requestId.forContent([
              vehicleId,
              services,
              slot.toIso8601String(),
              useReward,
              note,
            ]),
            vehicleId: vehicleId,
            serviceIds: services,
            startsAt: slot,
            useReward: useReward,
            note: note,
          );
    } on RejectedFailure catch (failure) {
      if (failure.code == 'slot_unavailable' && mounted) {
        setState(() => _slot = null);
        ref
          ..invalidate(slotsProvider)
          ..invalidate(nextSlotsProvider);
      }
      rethrow;
    }
    if (!mounted) return;
    ref.read(soundsProvider.notifier).play(AppSound.sent);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(CustomerL10n.of(context).bookingSent)),
    );
    ref.invalidate(bookingsProvider);
    context.goInstead(Routes.booking(id));
  }

  void _choose(String id, {required bool selected}) => setState(() {
    selected ? _services.add(id) : _services.remove(id);
    // What comes next moves up into view.
    _choosing = _services.isEmpty;
    // A different length may not fit the chosen time.
    _slot = null;
  });

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final shared = SharedL10n.of(context);
    final services = [
      for (final service in ref.watch(servicesProvider).requireValue)
        if (service.isBookable) service,
    ];
    final vehicles = ref.watch(vehiclesProvider).requireValue;
    // One just added is the one to book for.
    ref.listen(vehiclesProvider, (before, now) {
      final known = {...?before?.value?.map((v) => v.id)};
      final added = now.value?.where((v) => !known.contains(v.id)).firstOrNull;
      if (before?.value != null && added != null) {
        setState(() => _vehicleId = added.id);
      }
    });
    final settings = ref.watch(bookingSettingsProvider).requireValue;
    final hours = ref.watch(businessHoursProvider).requireValue;
    final rewards = ref.watch(loyaltyProvider).value?.availableRewards ?? 0;
    final lastVehicle = ref
        .watch(bookingsProvider)
        .value
        ?.map((b) => b.vehicle?.id)
        .nonNulls
        .firstOrNull;

    final chosen = services.where((s) => _services.contains(s.id)).toList();
    final choosing = _choosing || chosen.isEmpty;
    final vehicleId = [
      _vehicleId,
      lastVehicle,
      vehicles.firstOrNull?.id,
    ].where((id) => vehicles.any((v) => v.id == id)).firstOrNull;
    // One the centre stopped offering is not among them.
    final ids = chosen.map((s) => s.id).toList()..sort();
    final key = ids.join(',');
    final nearest = nextSlotsProvider(key);
    final slot =
        _slot ??
        (chosen.isEmpty || _otherTime
            ? null
            : ref.watch(nearest).value?.firstOrNull);

    final canUseReward = rewards > 0 && chosen.any((s) => s.countsForLoyalty);
    final useReward = canUseReward && _useReward;
    final total = chosen.fold(
      0,
      (sum, s) => sum + (useReward && s.countsForLoyalty ? 0 : s.price),
    );
    final missing = chosen.isEmpty
        ? l10n.chooseServiceFirst
        : vehicleId == null
        ? l10n.chooseVehicleFirst
        : slot == null
        ? l10n.chooseTimeFirst
        : null;

    return PageFrame(
      title: l10n.newBooking,
      maxWidth: 720,
      bottom: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.sm,
        children: [
          Text(
            missing ??
                '${formatSoon(context, slot!)} · ${context.money(total)}',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleSmall,
          ),
          ActionButton(
            label: l10n.sendBooking,
            icon: Icons.event_available,
            onPressed: missing == null
                ? () => _send(ids, vehicleId!, slot!, useReward)
                : null,
          ),
        ],
      ),
      children: [
        SectionTitle(l10n.chooseServices),
        if (services.isEmpty) Text(l10n.servicesEmptyMessage),
        for (final service in choosing ? services : chosen)
          Padding(
            padding: const EdgeInsets.only(bottom: Spacing.sm),
            child: _ServiceChoice(
              service,
              chosen: _services.contains(service.id),
              onChanged: (selected) => _choose(service.id, selected: selected),
            ),
          ),
        if (!choosing)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: () => setState(() => _choosing = true),
              icon: const Icon(Icons.add),
              label: Text(l10n.addService),
            ),
          ),
        SectionTitle(l10n.chooseVehicle),
        Wrap(
          spacing: Spacing.sm,
          runSpacing: Spacing.sm,
          children: [
            for (final vehicle in vehicles)
              ChoiceChip(
                avatar: const Icon(Icons.directions_car_outlined),
                label: Text(vehicle.title(context)),
                selected: vehicle.id == vehicleId,
                onSelected: (_) => setState(() => _vehicleId = vehicle.id),
              ),
            ActionChip(
              avatar: const Icon(Icons.add),
              label: Text(l10n.addVehicle),
              onPressed: () => context.go(Routes.newVehicle),
            ),
          ],
        ),
        if (chosen.isNotEmpty) ...[
          if (_otherTime) ...[
            DayAndTime(
              settings: settings,
              hours: hours,
              slotsOf: (day) => slotsProvider((day: day, services: key)),
              selected: slot,
              onSelected: (slot) => setState(() => _slot = slot),
            ),
            const SizedBox(height: Spacing.sm),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: () => setState(() {
                  _otherTime = false;
                  _slot = null;
                }),
                icon: const Icon(Icons.bolt),
                label: Text(l10n.nearestTimes),
              ),
            ),
          ] else ...[
            SectionTitle(l10n.nearestTimes),
            AsyncView(
              value: ref.watch(nearest),
              onRetry: () => ref.invalidate(nearest),
              skeleton: SkeletonShape.lines,
              builder: (times) => times.isEmpty
                  ? Text(l10n.noNearest)
                  : TimeChips(
                      times: times,
                      selected: slot,
                      onSelected: (slot) => setState(() => _slot = slot),
                      label: (time) => formatSoon(context, time),
                    ),
            ),
            const SizedBox(height: Spacing.sm),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: OutlinedButton.icon(
                onPressed: () => setState(() {
                  _otherTime = true;
                  _slot = null;
                }),
                icon: const Icon(Icons.calendar_month_outlined),
                label: Text(l10n.otherTime),
              ),
            ),
          ],
          const SizedBox(height: Spacing.lg),
          PaddedCard(
            children: [
              for (final service in chosen)
                InfoRow(
                  label: context.pick(service.nameAr, service.nameEn),
                  value: useReward && service.countsForLoyalty
                      ? shared.free
                      : servicePrice(
                          context,
                          service.price,
                          service.priceIsStarting,
                        ),
                ),
              InfoRow(
                label: l10n.duration,
                value: shared.minutes(
                  chosen.fold(0, (sum, s) => sum + s.durationMinutes),
                ),
              ),
              const Divider(height: Spacing.lg),
              InfoRow(
                label: l10n.estimatedTotal,
                value: context.money(total),
                emphasized: true,
              ),
            ],
          ),
          if (canUseReward)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.useReward),
              value: _useReward,
              onChanged: (value) => setState(() => _useReward = value),
            ),
          const SizedBox(height: Spacing.md),
          AppTextField(
            controller: _note,
            label: l10n.noteOptional,
            maxLength: 500,
            maxLines: 3,
          ),
        ],
      ],
    );
  }
}

class _ServiceChoice extends StatelessWidget {
  const _ServiceChoice(
    this.service, {
    required this.chosen,
    required this.onChanged,
  });

  final CarService service;
  final bool chosen;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) => Card(
    shape: BrandTheme.cardShape.copyWith(
      side: chosen
          ? const BorderSide(color: BrandColors.gold, width: 2)
          : BorderSide.none,
    ),
    child: CheckboxListTile(
      value: chosen,
      activeColor: BrandColors.gold,
      checkColor: BrandColors.black,
      contentPadding: const EdgeInsetsDirectional.only(
        start: Spacing.sm,
        end: Spacing.sm,
      ),
      secondary: Thumbnail(
        service.images.firstOrNull?.storagePath,
        icon: Icons.car_repair_outlined,
        size: 56,
      ),
      title: Text(context.pick(service.nameAr, service.nameEn)),
      subtitle: Text(
        '${servicePrice(context, service.price, service.priceIsStarting)}'
        ' · ${SharedL10n.of(context).minutes(service.durationMinutes)}',
      ),
      onChanged: (value) => onChanged(value!),
    ),
  );
}
