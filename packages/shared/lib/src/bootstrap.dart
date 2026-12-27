import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:services/services.dart';

import 'providers.dart';

/// Starts [app] with its device-level dependencies ready.
Future<void> bootstrap(Widget app) async {
  WidgetsFlutterBinding.ensureInitialized();
  usePathUrlStrategy();
  registerFontLicense();

  final config = readBuildConfig();
  runApp(
    ProviderScope(
      // Failed reads are tried again by the user, who sees why they failed.
      retry: (_, _) => null,
      overrides: [
        keyValueStoreProvider.overrideWithValue(await _openStore()),
        if (config is ConfigReady)
          supabaseClientProvider.overrideWithValue(
            await openSupabase(config.config),
          ),
      ],
      child: app,
    ),
  );
}

/// Browsers can block site storage. Preferences are not worth refusing to start
/// over, so report it and continue with defaults.
Future<KeyValueStore> _openStore() async {
  try {
    return await SharedPreferencesStore.open();
  } catch (error, stackTrace) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stackTrace,
        library: 'al_hatap bootstrap',
        context: ErrorDescription('while opening device storage'),
      ),
    );
    return InMemoryStore();
  }
}
