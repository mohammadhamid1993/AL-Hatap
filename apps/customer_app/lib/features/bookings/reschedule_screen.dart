import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import '../../l10n/customer_l10n.dart';
import '../../state.dart';
import '../../widgets/common.dart';
import 'booking_actions.dart';
import 'time_picker.dart';

/// Moves a booking to another time without giving it up.
class RescheduleScreen extends ConsumerStatefulWidget {
  const RescheduleScreen({required this.id, super.key});

  final String id;

  @override
  ConsumerState<RescheduleScreen> createState() => _RescheduleScreenState();
}

class _RescheduleScreenState extends ConsumerState<RescheduleScreen> {
  DateTime? _slot;

  Future<void> _move() async {
    final messenger = ScaffoldMessenger.of(context);
    final moved = CustomerL10n.of(context).timeChanged;
    try {
      await ref.read(bookingRepositoryProvider).reschedule(widget.id, _slot!);
    } on RejectedFailure catch (failure) {
      if (failure.code == 'slot_unavailable' && mounted) {
        setState(() => _slot = null);
        ref.invalidate(rescheduleSlotsProvider);
      }
      rethrow;
    }
    ref.invalidate(bookingsProvider);
    messenger.showSnackBar(SnackBar(content: Text(moved)));
    if (mounted) context.goBack();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = CustomerL10n.of(context);
    final bookings = ref.watch(bookingsProvider);
    final settings = ref.watch(bookingSettingsProvider).value;
    final hours = ref.watch(businessHoursProvider).value;
    // Both are needed to offer any time.
    final rules = settings == null
        ? bookingSettingsProvider
        : businessHoursProvider;
    final booking = bookings.value?.where((b) => b.id == widget.id).firstOrNull;
    final movable =
        booking != null && settings != null && canChange(booking, settings);
    return PageFrame(
      title: l10n.changeTime,
      maxWidth: 720,
      bottom: movable
          ? ActionButton(
              label: _slot == null
                  ? l10n.chooseTimeFirst
                  : '${l10n.changeTime}: ${formatSoon(context, _slot!)}',
              onPressed: _slot == null ? null : _move,
            )
          : null,
      children: [
        AccountOnly(
          child: AsyncView(
            value: bookings,
            onRetry: () => ref.invalidate(bookingsProvider),
            builder: (_) => booking == null
                ? const NothingHere()
                : settings == null || hours == null
                ? AsyncView<Object>(
                    value: ref.watch(rules),
                    onRetry: () => ref
                      ..invalidate(bookingSettingsProvider)
                      ..invalidate(businessHoursProvider),
                    skeleton: SkeletonShape.lines,
                    builder: (_) => const SizedBox.shrink(),
                  )
                : !movable
                ? Text(
                    SharedL10n.of(context).serverError('booking_not_movable'),
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.currentTime(
                          context.formatDateTime(booking.startsAt),
                        ),
                      ),
                      DayAndTime(
                        settings: settings,
                        hours: hours,
                        slotsOf: (day) =>
                            rescheduleSlotsProvider((id: widget.id, day: day)),
                        selected: _slot,
                        onSelected: (slot) => setState(() => _slot = slot),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
