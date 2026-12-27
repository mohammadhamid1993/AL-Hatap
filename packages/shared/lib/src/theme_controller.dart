import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:models/models.dart';

import 'providers.dart';

final themeControllerProvider =
    NotifierProvider<ThemeController, ThemePreference>(ThemeController.new);

class ThemeController extends Notifier<ThemePreference> {
  @override
  ThemePreference build() => ref.watch(settingsRepositoryProvider).loadTheme();

  /// Switches the theme now and saves it. When saving fails the new theme
  /// still applies until the app is closed.
  Future<Result<void>> toggle() {
    state = switch (state) {
      ThemePreference.dark => ThemePreference.light,
      ThemePreference.light => ThemePreference.dark,
    };
    return ref.read(settingsRepositoryProvider).saveTheme(state);
  }
}
