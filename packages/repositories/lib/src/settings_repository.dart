import 'package:core/core.dart';
import 'package:models/models.dart';
import 'package:services/services.dart';

abstract interface class SettingsRepository {
  ThemePreference loadTheme();

  Future<Result<void>> saveTheme(ThemePreference theme);
}

final class LocalSettingsRepository implements SettingsRepository {
  const LocalSettingsRepository(this._store);

  static const _themeKey = 'settings.theme';

  final KeyValueStore _store;

  @override
  ThemePreference loadTheme() =>
      ThemePreference.values.asNameMap()[_store.getString(_themeKey)] ??
      ThemePreference.fallback;

  @override
  Future<Result<void>> saveTheme(ThemePreference theme) async {
    try {
      await _store.setString(_themeKey, theme.name);
      return const Success(null);
    } on Exception catch (error) {
      return Failed(StorageFailure(cause: error));
    }
  }
}
