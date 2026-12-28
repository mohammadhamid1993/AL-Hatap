import 'dart:async';

import 'package:design_system/design_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:repositories/repositories.dart';
import 'package:shared/shared.dart';

import '../../l10n/admin_l10n.dart';
import '../../state.dart';
import 'access_gate.dart';

/// Whether the panel is locked because nobody used it for a while. Opened again
/// with the authenticator's code.
final idleLockProvider = NotifierProvider<IdleLockController, bool>(
  IdleLockController.new,
);

/// Minutes without use before the panel locks.
final idleMinutesProvider = NotifierProvider<IdleMinutesController, int>(
  IdleMinutesController.new,
);

class IdleMinutesController extends Notifier<int> {
  static const choices = [15, 30, 60];
  static const _key = 'lock.minutes';

  @override
  int build() {
    final saved = int.tryParse(
      ref.watch(keyValueStoreProvider).getString(_key) ?? '',
    );
    return choices.contains(saved) ? saved! : 30;
  }

  Future<void> choose(int minutes) async {
    await ref.read(keyValueStoreProvider).setString(_key, '$minutes');
    state = minutes;
  }
}

class IdleLockController extends Notifier<bool> {
  static const _key = 'lock.last_use';

  /// How often the last use is written down.
  static const _step = Duration(seconds: 20);

  Timer? _timer;
  DateTime? _written;

  Duration get _limit => Duration(minutes: ref.read(idleMinutesProvider));

  @override
  bool build() {
    ref.onDispose(() => _timer?.cancel());
    // Someone who signs in starts anew.
    ref
      ..listen(userIdProvider, (_, id) => id == null ? _forget() : open())
      ..listen(idleMinutesProvider, (_, _) => _wait());
    if (ref.read(userIdProvider) == null) return false;
    final left = _left();
    if (left <= Duration.zero) return true;
    _timer = Timer(left, check);
    return false;
  }

  Duration _left() {
    final last = DateTime.tryParse(
      ref.read(keyValueStoreProvider).getString(_key) ?? '',
    );
    // Never written down: this is the first use.
    if (last == null) return _limit;
    final left = last.add(_limit).difference(DateTime.now().toUtc());
    return left > _limit ? _limit : left;
  }

  void _wait() {
    _timer?.cancel();
    if (!state) _timer = Timer(_left() + const Duration(seconds: 1), check);
  }

  void _forget() {
    _timer?.cancel();
    state = false;
  }

  /// Someone is using the panel.
  void used() {
    if (state || ref.read(userIdProvider) == null) return;
    final now = DateTime.now().toUtc();
    if (_written case final last? when now.difference(last) < _step) return;
    // Back after the time ran out, before the timer noticed.
    if (_left() <= Duration.zero) return check();
    _write(now);
  }

  void open() {
    state = false;
    _write(DateTime.now().toUtc());
  }

  void _write(DateTime now) {
    _written = now;
    unawaited(
      ref
          .read(keyValueStoreProvider)
          .setString(_key, now.toIso8601String())
          .catchError((_) {}),
    );
    _wait();
  }

  /// Locks if the time has run out.
  void check() {
    if (ref.read(userIdProvider) == null) return;
    if (_left() <= Duration.zero) {
      _timer?.cancel();
      state = true;
    } else {
      _wait();
    }
  }
}

/// Covers the whole panel, dialogs included, while it is locked. What was open
/// stays as it was.
class IdleLock extends ConsumerStatefulWidget {
  const IdleLock({required this.child, super.key});

  final Widget child;

  @override
  ConsumerState<IdleLock> createState() => _IdleLockState();
}

class _IdleLockState extends ConsumerState<IdleLock> {
  late final _lifecycle = AppLifecycleListener(
    onShow: () => ref.read(idleLockProvider.notifier).check(),
  );

  bool _key(KeyEvent _) {
    ref.read(idleLockProvider.notifier).used();
    return false;
  }

  @override
  void initState() {
    super.initState();
    _lifecycle;
    HardwareKeyboard.instance.addHandler(_key);
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_key);
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Whoever still has to pass the second step has nothing to lock.
    final locked =
        ref.watch(idleLockProvider) &&
        ref.watch(accessProvider).value == AdminAccess.granted;
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => ref.read(idleLockProvider.notifier).used(),
      onPointerSignal: (_) => ref.read(idleLockProvider.notifier).used(),
      child: Stack(
        // What is hidden has no size to give it.
        fit: StackFit.expand,
        children: [
          ExcludeFocus(
            excluding: locked,
            child: Visibility(
              visible: !locked,
              maintainState: true,
              child: widget.child,
            ),
          ),
          if (locked) Overlay.wrap(child: const _Locked()),
        ],
      ),
    );
  }
}

class _Locked extends ConsumerWidget {
  const _Locked();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AdminL10n.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(Spacing.lg),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Spacing.md,
                children: [
                  const Center(child: BrandLogo()),
                  Text(
                    l10n.lockedTitle,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  Text(l10n.lockedMessage, textAlign: TextAlign.center),
                  const CodeForm(),
                  ActionButton(
                    label: SharedL10n.of(context).signOut,
                    style: ActionStyle.text,
                    onPressed: () => ref.read(authRepositoryProvider).signOut(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
