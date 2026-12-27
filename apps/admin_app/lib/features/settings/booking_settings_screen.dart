import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../state.dart';
import '../../widgets/common.dart';

class BookingSettingsScreen extends ConsumerWidget {
  const BookingSettingsScreen({super.key});

  Future<void> _addHours(
    BuildContext context,
    WidgetRef ref,
    int weekday,
    String day,
  ) async {
    final l10n = AdminL10n.of(context);
    final opens = await showTimePicker(
      context: context,
      helpText: '$day: ${l10n.opensAt}',
      initialTime: const TimeOfDay(hour: 9, minute: 0),
    );
    if (opens == null || !context.mounted) return;
    final closes = await showTimePicker(
      context: context,
      helpText: '$day: ${l10n.closesAt}',
      initialTime: const TimeOfDay(hour: 17, minute: 0),
    );
    if (closes == null || !context.mounted) return;
    String text(TimeOfDay time) =>
        '${'${time.hour}'.padLeft(2, '0')}:${'${time.minute}'.padLeft(2, '0')}';
    await runAction(context, () async {
      await ref
          .read(centreRepositoryProvider)
          .addHours(weekday, text(opens), text(closes));
      ref.invalidate(businessHoursProvider);
    });
  }

  Future<void> _addHoliday(BuildContext context, WidgetRef ref) async {
    final l10n = AdminL10n.of(context);
    final nameAr = TextEditingController();
    final nameEn = TextEditingController();
    final today = baghdadToday();
    var from = today;
    var to = today;
    final saved = await showFormDialog(
      context,
      title: l10n.addHoliday,
      fields: (_, setState) => [
        AppTextField(controller: nameAr, label: l10n.nameAr, required: true),
        AppTextField(controller: nameEn, label: l10n.nameEn, ltr: true),
        DateField(
          label: l10n.from,
          value: from,
          first: today,
          onChanged: (day) => setState(() {
            from = day!;
            if (to.isBefore(from)) to = from;
          }),
        ),
        DateField(
          label: l10n.to,
          value: to,
          first: from,
          onChanged: (day) => setState(() => to = day!),
        ),
      ],
      onSave: () => ref
          .read(centreRepositoryProvider)
          .addHoliday(
            from: from,
            to: to,
            nameAr: nameAr.text.trim(),
            nameEn: optionalText(nameEn),
          ),
    );
    if (saved) ref.invalidate(holidaysProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    final shared = SharedL10n.of(context);
    // Any known Sunday, only for the names of the days.
    final days = [
      for (var i = 0; i < 7; i++)
        context.formatDay(DateTime(2023, 1, 1 + i)).split(' ').first,
    ];
    String time(String wire) {
      final [hour, minute, ...] = wire.split(':').map(int.parse).toList();
      return context.formatTime(
        fromBaghdadTime(DateTime(2023, 1, 1, hour, minute)),
      );
    }

    return PageFrame(
      title: l10n.bookingSettings,
      maxWidth: 640,
      children: [
        AsyncView(
          value: ref.watch(bookingSettingsProvider),
          onRetry: () => ref.invalidate(bookingSettingsProvider),
          builder: _RulesForm.new,
        ),
        SectionTitle(l10n.workingHours),
        AsyncView(
          value: ref.watch(businessHoursProvider),
          onRetry: () => ref.invalidate(businessHoursProvider),
          builder: (hours) => Card(
            child: Column(
              children: [
                for (final (weekday, day) in days.indexed)
                  ListTile(
                    title: Text(day),
                    subtitle: Wrap(
                      spacing: Spacing.sm,
                      children: [
                        for (final period in hours)
                          if (period.weekday == weekday)
                            InputChip(
                              label: Text(
                                '${time(period.opensAt)} – '
                                '${time(period.closesAt)}',
                              ),
                              deleteButtonTooltipMessage: shared.delete,
                              onDeleted: () => runAction(context, () async {
                                await ref
                                    .read(centreRepositoryProvider)
                                    .deleteHours(period.id);
                                ref.invalidate(businessHoursProvider);
                              }),
                            ),
                        if (!hours.any((p) => p.weekday == weekday))
                          Text(l10n.closed),
                      ],
                    ),
                    trailing: IconButton(
                      onPressed: () => _addHours(context, ref, weekday, day),
                      tooltip: shared.add,
                      icon: const Icon(Icons.add),
                    ),
                  ),
              ],
            ),
          ),
        ),
        SectionTitle(
          l10n.holidays,
          action: TextButton(
            onPressed: () => _addHoliday(context, ref),
            child: Text(shared.add),
          ),
        ),
        AsyncView(
          value: ref.watch(holidaysProvider),
          onRetry: () => ref.invalidate(holidaysProvider),
          builder: (holidays) => holidays.isEmpty
              ? Text(l10n.noHolidays)
              : Card(
                  child: Column(
                    children: [
                      for (final holiday in holidays)
                        ListTile(
                          title: Text(
                            context.pick(holiday.nameAr, holiday.nameEn),
                          ),
                          subtitle: Text(
                            holiday.startsOn == holiday.endsOn
                                ? context.formatDay(holiday.startsOn)
                                : '${context.formatDay(holiday.startsOn)} – '
                                      '${context.formatDay(holiday.endsOn)}',
                          ),
                          trailing: IconButton(
                            onPressed: () => runAction(context, () async {
                              await ref
                                  .read(centreRepositoryProvider)
                                  .deleteHoliday(holiday.id);
                              ref.invalidate(holidaysProvider);
                            }),
                            tooltip: shared.delete,
                            icon: const Icon(Icons.delete_outline),
                          ),
                        ),
                    ],
                  ),
                ),
        ),
        const SizedBox(height: Spacing.sm),
        Text(l10n.holidayNote, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _RulesForm extends ConsumerStatefulWidget {
  const _RulesForm(this.settings);

  final BookingSettings settings;

  @override
  ConsumerState<_RulesForm> createState() => _RulesFormState();
}

class _RulesFormState extends ConsumerState<_RulesForm> {
  final _form = GlobalKey<FormState>();
  late final _capacity = _field(widget.settings.capacity);
  late final _perDay = _field(widget.settings.maxBookingsPerDay);
  late final _perCustomer = _field(widget.settings.maxActivePerCustomer);
  late final _notice = _field(widget.settings.minNoticeMinutes);
  late final _ahead = _field(widget.settings.maxDaysAhead);
  late final _cutoff = _field(widget.settings.cancelCutoffMinutes);
  late int _interval = widget.settings.slotIntervalMinutes;

  static TextEditingController _field(int? value) =>
      TextEditingController(text: value?.toString());

  @override
  void dispose() {
    for (final controller in [
      _capacity,
      _perDay,
      _perCustomer,
      _notice,
      _ahead,
      _cutoff,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final messenger = ScaffoldMessenger.of(context);
    final saved = SharedL10n.of(context).saved;
    await ref
        .read(centreRepositoryProvider)
        .updateBooking(
          BookingSettings(
            capacity: int.parse(_capacity.text),
            maxBookingsPerDay: int.tryParse(_perDay.text),
            maxActivePerCustomer: int.parse(_perCustomer.text),
            slotIntervalMinutes: _interval,
            minNoticeMinutes: int.parse(_notice.text),
            maxDaysAhead: int.parse(_ahead.text),
            cancelCutoffMinutes: int.parse(_cutoff.text),
          ),
        );
    ref.invalidate(bookingSettingsProvider);
    messenger.showSnackBar(SnackBar(content: Text(saved)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AdminL10n.of(context);
    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: Spacing.md,
        children: [
          NumberField(
            controller: _capacity,
            label: l10n.capacity,
            min: 1,
            max: 100,
          ),
          NumberField(
            controller: _perDay,
            label: l10n.maxPerDay,
            helper: l10n.emptyMeansNoLimit,
            required: false,
            min: 1,
            max: 1000,
          ),
          NumberField(
            controller: _perCustomer,
            label: l10n.maxPerCustomer,
            min: 1,
            max: 20,
          ),
          DropdownButtonFormField<int>(
            initialValue: _interval,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.slotInterval),
            items: [
              for (final minutes in {
                15,
                30,
                45,
                60,
                90,
                120,
                _interval,
              }.toList()..sort())
                DropdownMenuItem(
                  value: minutes,
                  child: Text(SharedL10n.of(context).minutes(minutes)),
                ),
            ],
            onChanged: (value) => _interval = value!,
          ),
          NumberField(controller: _notice, label: l10n.minNotice, max: 43200),
          NumberField(
            controller: _ahead,
            label: l10n.maxDaysAhead,
            min: 1,
            max: 365,
          ),
          NumberField(
            controller: _cutoff,
            label: l10n.cancelCutoff,
            max: 43200,
          ),
          ActionButton(label: SharedL10n.of(context).save, onPressed: _save),
        ],
      ),
    );
  }
}
