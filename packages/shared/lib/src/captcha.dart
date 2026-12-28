import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'captcha_native.dart' if (dart.library.js_interop) 'captcha_web.dart';
import 'providers.dart';
import 'settings_controllers.dart';

/// Gives the token to send with a password, or null while the check is off.
/// Each one works once.
final captchaProvider = Provider<Future<String?> Function()>((ref) {
  final siteKey = switch (ref.watch(configStatusProvider)) {
    ConfigReady(:final config) => config.turnstileSiteKey,
    _ => null,
  };
  if (siteKey == null) return () async => null;
  return () => askTurnstile(
    siteKey,
    language: ref.read(languageControllerProvider).code,
  );
});
