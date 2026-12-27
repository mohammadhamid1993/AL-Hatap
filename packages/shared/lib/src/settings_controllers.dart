import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:models/models.dart';

import 'providers.dart';

final themeControllerProvider =
    NotifierProvider<ThemeController, ThemePreference>(ThemeController.new);

final languageControllerProvider =
    NotifierProvider<LanguageController, AppLanguage>(LanguageController.new);

/// A failed save does not undo the change: it lasts until the app is closed.
class ThemeController extends Notifier<ThemePreference> {
  @override
  ThemePreference build() => ref.watch(settingsRepositoryProvider).loadTheme();

  Future<Result<void>> select(ThemePreference theme) {
    state = theme;
    return ref.read(settingsRepositoryProvider).saveTheme(theme);
  }
}

/// A failed save does not undo the change: it lasts until the app is closed.
class LanguageController extends Notifier<AppLanguage> {
  @override
  AppLanguage build() => ref.watch(settingsRepositoryProvider).loadLanguage();

  Future<Result<void>> select(AppLanguage language) {
    state = language;
    return ref.read(settingsRepositoryProvider).saveLanguage(language);
  }
}
