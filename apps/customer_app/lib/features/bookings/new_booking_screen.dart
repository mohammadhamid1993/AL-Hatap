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
import '../../state.dart';
import '../../widgets/common.dart';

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
  int _step = 0;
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
        setState(() {
          _slot = null;
          _step = 1;
        });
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

    final missing = switch (_step) {
      0 when chosen.isEmpty => l10n.chooseServiceFirst,
      0 when vehicleId == null => l10n.chooseVehicleFirst,
      1 when _slot == null => l10n.chooseTimeFirst,
      _ => null,
    };
    final steps = [l10n.stepService, l10n.stepTime, l10n.stepConfirm];

    return PopScope(
      canPop: _step == 0,
      onPopInvokedWithResult: (left, _) {
        if (!left) setState(() => _step--);
      },
      child: PageFrame(
        // Each step starts at its top.
        key: ValueKey(_step),
        title: l10n.newBooking,
        maxWidth: 720,
        bottom: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: Spacing.sm,
          children: [
            if (missing != null) Text(missing, textAlign: TextAlign.center),
            if (_step < 2)
              FilledButton(
                onPressed: missing == null
                    ? () => setState(() => _step++)
                    : null,
                child: Text(l10n.next),
              )
            else
              ActionButton(
                label: l10n.sendBooking,
                icon: Icons.event_available,
                onPressed: _slot == null || vehicleId == null || chosen.isEmpty
                    ? null
                    : () => _send(vehicleId, useReward),
              ),
          ],
        ),
        children: [
          _Steps(
            names: steps,
            current: _step,
            onChosen: (step) => setState(() => _step = step),
          ),
          ...switch (_step) {
            0 => [
              SectionTitle(l10n.chooseServices),
              if (services.isEmpty) Text(l10n.servicesEmptyMessage),
              for (final service in services)
                Padding(
                  padding: const EdgeInsets.only(bottom: Spacing.sm),
                  child: _ServiceChoice(
                    service,
                    chosen: _services.contains(service.id),
                    onChanged: (selected) => setState(() {
                      selected
                          ? _services.add(service.id)
                          : _services.remove(service.id);
                      // A different length may not fit the chosen time.
                      _slot = null;
                    }),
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
                      onSelected: (_) =>
                          setState(() => _vehicleId = vehicle.id),
                    ),
                  ActionChip(
                    avatar: const Icon(Icons.add),
                    label: Text(l10n.addVehicle),
                    onPressed: () => context.push(Routes.newVehicle),
                  ),
                ],
              ),
            ],
            1 => [
              SectionTitle(l10n.chooseDay),
              if (days.isEmpty)
                Text(l10n.noOpenDays)
              else
                SizedBox(
                  height:
                      MediaQuery.textScalerOf(context).scale(40) + Spacing.md,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: days.length,
                    separatorBuilder: (_, _) =>
                        const SizedBox(width: Spacing.sm),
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
              if (_day case final day?) ...[
                SectionTitle(l10n.chooseTime),
                _Slots(
                  slotKey: (
                    day: day,
                    services: (chosen.map((s) => s.id).toList()..sort()).join(
                      ',',
                    ),
                  ),
                  selected: _slot,
                  onSelected: (slot) => setState(() => _slot = slot),
                ),
              ],
            ],
            _ => [
              const SizedBox(height: Spacing.lg),
              PaddedCard(
                children: [
                  if (_slot case final slot?)
                    InfoRow(
                      label: l10n.time,
                      value: context.formatDateTime(slot),
                    ),
                  if (vehicles.where((v) => v.id == vehicleId).firstOrNull
                      case final vehicle?)
                    InfoRow(
                      label: l10n.chooseVehicle,
                      value: vehicle.title(context),
                    ),
                  InfoRow(
                    label: l10n.duration,
                    value: shared.minutes(
                      chosen.fold(0, (sum, s) => sum + s.durationMinutes),
                    ),
                  ),
                  const Divider(height: Spacing.lg),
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
              const SizedBox(height: Spacing.lg),
              AppTextField(
                controller: _note,
                label: l10n.noteOptional,
                maxLength: 500,
                maxLines: 3,
              ),
            ],
          },
        ],
      ),
    );
  }
}

/// Where the person is in the three steps. Earlier ones can be opened again.
class _Steps extends StatelessWidget {
  const _Steps({
    required this.names,
    required this.current,
    required this.onChosen,
  });

  final List<String> names;
  final int current;
  final ValueChanged<int> onChosen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Semantics(
      container: true,
      label: CustomerL10n.of(context).stepOf('${current + 1}', names[current]),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (index, name) in names.indexed)
            Expanded(
              child: InkWell(
                onTap: index < current ? () => onChosen(index) : null,
                borderRadius: Radii.control,
                child: Column(
                  spacing: Spacing.xs,
                  children: [
                    Row(
                      children: [
                        _line(
                          colors,
                          shown: index > 0,
                          passed: index <= current,
                        ),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 250),
                          width: 40,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: index <= current
                                ? BrandColors.amber
                                : colors.surfaceContainerHighest,
                          ),
                          child: index < current
                              ? const Icon(
                                  Icons.check,
                                  color: BrandColors.black,
                                )
                              : Text(
                                  '${index + 1}',
                                  textScaler: TextScaler.noScaling,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    color: index == current
                                        ? BrandColors.black
                                        : colors.onSurfaceVariant,
                                  ),
                                ),
                        ),
                        _line(
                          colors,
                          shown: index < names.length - 1,
                          passed: index < current,
                        ),
                      ],
                    ),
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelMedium,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _line(
    ColorScheme colors, {
    required bool shown,
    required bool passed,
  }) => Expanded(
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      height: 2,
      color: !shown
          ? Colors.transparent
          : passed
          ? BrandColors.amber
          : colors.outlineVariant,
    ),
  );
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
    shape: RoundedRectangleBorder(
      borderRadius: Radii.card,
      side: chosen
          ? const BorderSide(color: BrandColors.amber, width: 2)
          : BorderSide.none,
    ),
    child: CheckboxListTile(
      value: chosen,
      activeColor: BrandColors.amber,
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
