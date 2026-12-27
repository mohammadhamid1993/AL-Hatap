import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:shared/shared.dart';

import 'l10n/customer_l10n.dart';
import 'router.dart';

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
  Widget build(BuildContext context) => AlHatapApp(
    title: (context) => CustomerL10n.of(context).appTitle,
    router: _router,
    localizationsDelegate: CustomerL10n.delegate,
  );
}
