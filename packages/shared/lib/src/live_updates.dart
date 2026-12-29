import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

import 'providers.dart';

/// Keeps what is on the screen up to date without a refresh. The server reports
/// changes only to those who are signed in; the others see them when they come
/// back to the app.
class LiveUpdates extends ConsumerStatefulWidget {
  const LiveUpdates({required this.affected, required this.child, super.key});

  /// What to load again when a table changes, by the table's name.
  final Map<String, List<ProviderOrFamily>> affected;
  final Widget child;

  @override
  ConsumerState<LiveUpdates> createState() => _LiveUpdatesState();
}

class _LiveUpdatesState extends ConsumerState<LiveUpdates> {
  /// One action on the server touches several tables.
  static const _settle = Duration(milliseconds: 400);

  /// Shorter absences, such as a system dialog, miss nothing.
  static const _absence = Duration(seconds: 20);

  /// How often to look for the server while it is out of reach.
  static const _again = Duration(seconds: 20);

  late final AppLifecycleListener _lifecycle;
  StreamSubscription<String?>? _changes;
  final _waiting = <String>{};
  Timer? _timer;
  Timer? _retry;
  late final _offline = ref.read(offlineCacheProvider).offline;
  DateTime? _hiddenAt;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onHide: () => _hiddenAt = DateTime.now(),
      // Phones drop the connection of an app in the background.
      onShow: () {
        final hiddenAt = _hiddenAt;
        if (hiddenAt != null &&
            DateTime.now().difference(hiddenAt) > _absence) {
          _changed(null);
        }
      },
    );
    _offline.addListener(_reachChanged);
    _reachChanged();
    ref.listenManual(
      userIdProvider,
      (_, id) => _follow(signedIn: id != null),
      fireImmediately: true,
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _retry?.cancel();
    _offline.removeListener(_reachChanged);
    unawaited(_changes?.cancel());
    _lifecycle.dispose();
    super.dispose();
  }

  /// The notice about saved data goes by itself once the server answers.
  void _reachChanged() {
    _retry?.cancel();
    _retry = _offline.value
        ? Timer.periodic(_again, (_) => _changed(null))
        : null;
  }

  void _follow({required bool signedIn}) {
    unawaited(_changes?.cancel());
    _changes = signedIn
        ? ref
              .read(changesRepositoryProvider)
              .watch(widget.affected.keys)
              .listen(_changed)
        : null;
  }

  void _changed(String? table) {
    _waiting.addAll(table == null ? widget.affected.keys : [table]);
    _timer ??= Timer(_settle, () {
      _timer = null;
      final providers = {
        for (final table in _waiting) ...?widget.affected[table],
      };
      _waiting.clear();
      providers.forEach(ref.invalidate);
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
