import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:services/services.dart';

final class _BrokenStore implements KeyValueStore {
  @override
  Future<void> removeWhere(bool Function(String key) test) async {}

  @override
  String? getString(String key) => 'unknown';

  @override
  Future<void> setString(String key, String value) =>
      Future.error(Exception('disk full'));
}

void main() {
  test('dark and Arabic are the defaults', () {
    final repository = LocalSettingsRepository(InMemoryStore());

    expect(repository.loadTheme(), ThemePreference.dark);
    expect(repository.loadLanguage(), AppLanguage.arabic);
  });

  test('a saved language is loaded back', () async {
    final store = InMemoryStore();

    await LocalSettingsRepository(store).saveLanguage(AppLanguage.english);

    expect(LocalSettingsRepository(store).loadLanguage(), AppLanguage.english);
  });

  test('a saved theme is loaded back', () async {
    final store = InMemoryStore();

    final result = await LocalSettingsRepository(store)
        .saveTheme(ThemePreference.light);

    expect(result, isA<Success<void>>());
    expect(LocalSettingsRepository(store).loadTheme(), ThemePreference.light);
  });

  test('unknown stored values fall back to the defaults', () {
    final repository = LocalSettingsRepository(_BrokenStore());

    expect(repository.loadTheme(), ThemePreference.dark);
    expect(repository.loadLanguage(), AppLanguage.arabic);
  });

  test('a storage error is returned as a failure', () async {
    final result = await LocalSettingsRepository(_BrokenStore())
        .saveTheme(ThemePreference.light);

    expect((result as Failed<void>).failure, isA<StorageFailure>());
  });
}
