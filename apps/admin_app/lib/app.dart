import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import 'features/access/idle_lock.dart';
import 'l10n/admin_l10n.dart';
import 'router.dart';
import 'state.dart';

class AdminApp extends StatefulWidget {
  const AdminApp({this.initialLocation, super.key});

  /// Opens the app on a specific route in tests.
  @visibleForTesting
  final String? initialLocation;

  @override
  State<AdminApp> createState() => _AdminAppState();
}

class _AdminAppState extends State<AdminApp> {
  late final GoRouter _router = createRouter(
    initialLocation: widget.initialLocation,
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => LiveUpdates(
    affected: liveTables,
    child: AlHatapApp(
      title: (context) => AdminL10n.of(context).appTitle,
      router: _router,
      localizationsDelegate: AdminL10n.delegate,
      cover: (child) => IdleLock(child: child),
    ),
  );
}
