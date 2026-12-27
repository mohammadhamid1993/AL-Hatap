import 'package:core/core.dart';
import 'package:models/models.dart';
import 'package:services/services.dart';

abstract interface class SettingsRepository {
  ThemePreference loadTheme();

  Future<Result<void>> saveTheme(ThemePreference theme);

  AppLanguage loadLanguage();

  Future<Result<void>> saveLanguage(AppLanguage language);
}

final class LocalSettingsRepository implements SettingsRepository {
  const LocalSettingsRepository(this._store);

  static const _themeKey = 'settings.theme';
  static const _languageKey = 'settings.language';

  final KeyValueStore _store;

  @override
  ThemePreference loadTheme() =>
      ThemePreference.values.asNameMap()[_store.getString(_themeKey)] ??
      ThemePreference.fallback;

  @override
  Future<Result<void>> saveTheme(ThemePreference theme) =>
      _save(_themeKey, theme.name);

  @override
  AppLanguage loadLanguage() =>
      AppLanguage.fromCode(_store.getString(_languageKey)) ??
      AppLanguage.fallback;

  @override
  Future<Result<void>> saveLanguage(AppLanguage language) =>
      _save(_languageKey, language.code);

  Future<Result<void>> _save(String key, String value) async {
    try {
      await _store.setString(key, value);
      return const Success(null);
    } on Exception catch (error) {
      return Failed(StorageFailure(cause: error));
    }
  }
}
