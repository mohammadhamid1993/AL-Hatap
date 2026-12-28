import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import 'l10n/customer_l10n.dart';
import 'push/push_controller.dart';
import 'router.dart';
import 'state.dart';

class CustomerApp extends StatefulWidget {
  const CustomerApp({this.initialLocation, super.key});

  /// Opens the app on a specific route in tests.
  @visibleForTesting
  final String? initialLocation;

  @override
  State<CustomerApp> createState() => _CustomerAppState();
}

class _CustomerAppState extends State<CustomerApp> {
  late final GoRouter _router = createRouter(
    initialLocation: widget.initialLocation,
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _Push(
    openPage: _router.go,
    child: LiveUpdates(
      affected: liveTables,
      child: AlHatapApp(
        title: (context) => CustomerL10n.of(context).appTitle,
        router: _router,
        localizationsDelegate: CustomerL10n.delegate,
      ),
    ),
  );
}

/// Runs push notifications for as long as the app does.
class _Push extends ConsumerStatefulWidget {
  const _Push({required this.openPage, required this.child});

  final void Function(String location) openPage;
  final Widget child;

  @override
  ConsumerState<_Push> createState() => _PushState();
}

class _PushState extends ConsumerState<_Push> {
  late final _lifecycle = AppLifecycleListener(
    onResume: () => ref.read(pushProvider.notifier).refresh(),
  );

  @override
  void initState() {
    super.initState();
    _lifecycle;
    ref.read(pushProvider.notifier).openPage = widget.openPage;
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(pushProvider, (_, _) {});
    return widget.child;
  }
}
