import 'package:shared_preferences/shared_preferences.dart';

/// Preferences and offline copies kept on the device.
///
/// Never store tokens here: they belong in secure storage.
abstract interface class KeyValueStore {
  String? getString(String key);

  Future<void> setString(String key, String value);

  Future<void> removeWhere(bool Function(String key) test);
}

final class SharedPreferencesStore implements KeyValueStore {
  const SharedPreferencesStore._(this._preferences);

  final SharedPreferencesWithCache _preferences;

  static Future<SharedPreferencesStore> open() async =>
      SharedPreferencesStore._(
        await SharedPreferencesWithCache.create(
          cacheOptions: const SharedPreferencesWithCacheOptions(),
        ),
      );

  @override
  String? getString(String key) => _preferences.getString(key);

  @override
  Future<void> setString(String key, String value) =>
      _preferences.setString(key, value);

  @override
  Future<void> removeWhere(bool Function(String key) test) async {
    for (final key in _preferences.keys.where(test).toList()) {
      await _preferences.remove(key);
    }
  }
}

/// Keeps values for the current run only: used when device storage cannot be
/// opened, and in tests.
final class InMemoryStore implements KeyValueStore {
  final Map<String, String> _values = {};

  @override
  String? getString(String key) => _values[key];

  @override
  Future<void> setString(String key, String value) async =>
      _values[key] = value;

  @override
  Future<void> removeWhere(bool Function(String key) test) async =>
      _values.removeWhere((key, _) => test(key));
}
