import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import '../install/install_prompt.dart';
import '../l10n/customer_l10n.dart';
import 'push_controller.dart';

/// Turns notifications on for whoever is signed in. Asks only where the
/// browser wants a tap: right after signing in, and rarely later.
class PushInvitation extends ConsumerStatefulWidget {
  const PushInvitation({required this.child, super.key});

  static const quiet = Duration(days: 7);
  static const storeKey = 'suggested.push';

  final Widget child;

  @override
  ConsumerState<PushInvitation> createState() => _PushInvitationState();
}

class _PushInvitationState extends ConsumerState<PushInvitation> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    ref.listenManual(userIdProvider, (before, now) {
      if (now != null && before == null) _askSoon(justSignedIn: true);
    });
    if (ref.read(userIdProvider) != null) _askSoon(justSignedIn: false);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  /// The page someone arrives at shows first, and the offer to install.
  void _askSoon({required bool justSignedIn}) {
    _timer?.cancel();
    _timer = Timer(
      Duration(seconds: justSignedIn ? 1 : 4),
      () => _ask(justSignedIn: justSignedIn),
    );
  }

  Future<void> _ask({required bool justSignedIn}) async {
    final askedLately = !isDue(
      ref,
      PushInvitation.storeKey,
      PushInvitation.quiet,
    );
    final needsTap = await ref.read(pushProvider.notifier).turnOnOrAsk();
    if (!needsTap || !mounted || (askedLately && !justSignedIn)) return;
    if (ref.read(userIdProvider) == null ||
        Navigator.of(context, rootNavigator: true).canPop()) {
      return;
    }
    await markSuggested(ref, PushInvitation.storeKey);
    if (mounted) await showSuggestion(context, const PushSheet());
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class PushSheet extends ConsumerWidget {
  const PushSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    return SuggestionSheet(
      picture: Icon(
        Icons.notifications_active_outlined,
        size: 56,
        color: Theme.of(context).colorScheme.primary,
      ),
      title: l10n.pushTitle,
      message: l10n.pushOffer,
      action: ActionButton(
        label: l10n.pushEnable,
        onPressed: () async {
          await ref.read(pushProvider.notifier).enable();
          if (context.mounted) Navigator.pop(context);
        },
      ),
    );
  }
}
