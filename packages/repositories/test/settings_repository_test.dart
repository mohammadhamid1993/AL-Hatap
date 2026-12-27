import 'package:core/core.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:services/services.dart';

final class _BrokenStore implements KeyValueStore {
  @override
  String? getString(String key) => 'not-a-theme';

  @override
  Future<void> setString(String key, String value) =>
      Future.error(Exception('disk full'));
}

void main() {
  test('dark is the default theme', () {
    expect(
      LocalSettingsRepository(InMemoryStore()).loadTheme(),
      ThemePreference.dark,
    );
  });

  test('a saved theme is loaded back', () async {
    final store = InMemoryStore();

    final result = await LocalSettingsRepository(store)
        .saveTheme(ThemePreference.light);

    expect(result, isA<Success<void>>());
    expect(LocalSettingsRepository(store).loadTheme(), ThemePreference.light);
  });

  test('an unknown stored value falls back to dark', () {
    expect(
      LocalSettingsRepository(_BrokenStore()).loadTheme(),
      ThemePreference.dark,
    );
  });

  test('a storage error is returned as a failure', () async {
    final result = await LocalSettingsRepository(_BrokenStore())
        .saveTheme(ThemePreference.light);

    expect((result as Failed<void>).failure, isA<StorageFailure>());
  });
}
