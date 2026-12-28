import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../l10n/customer_l10n.dart';
import '../state.dart';

/// How long a discount still lasts. Gone once it is over, when the prices are
/// read again.
class Countdown extends ConsumerStatefulWidget {
  const Countdown(this.endsAt, {super.key});

  final DateTime endsAt;

  @override
  ConsumerState<Countdown> createState() => _CountdownState();
}

class _CountdownState extends ConsumerState<Countdown> {
  /// The server puts the old price back within a minute.
  static const _server = Duration(seconds: 75);

  Timer? _timer;

  Duration get _left => widget.endsAt.difference(DateTime.now());

  @override
  void initState() {
    super.initState();
    _wait();
  }

  @override
  void didUpdateWidget(Countdown old) {
    super.didUpdateWidget(old);
    if (old.endsAt != widget.endsAt) _wait();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _wait() {
    _timer?.cancel();
    final left = _left;
    if (left <= -_server) return;
    _timer = left.isNegative
        ? Timer(left + _server, () {
            liveTables['products']!.forEach(ref.invalidate);
            liveTables['services']!.forEach(ref.invalidate);
            ref.invalidate(offersProvider);
          })
        // To the next full minute.
        : Timer(
            Duration(seconds: left.inSeconds % 60 + 1),
            () => setState(_wait),
          );
  }

  @override
  Widget build(BuildContext context) {
    final left = _left;
    if (left.isNegative) return const SizedBox.shrink();
    final l10n = CustomerL10n.of(context);
    final theme = Theme.of(context);
    final color = StatusColors.of(context).warning;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: Spacing.xs,
      children: [
        Icon(Icons.timer_outlined, size: 16, color: color),
        Flexible(
          child: Text(
            left.inDays > 0
                ? l10n.endsInDays('${left.inDays}', '${left.inHours % 24}')
                : l10n.endsInHours('${left.inHours}', '${left.inMinutes % 60}'),
            style: theme.textTheme.labelMedium?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}
