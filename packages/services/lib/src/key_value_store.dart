import 'package:shared_preferences/shared_preferences.dart';

/// Small non-sensitive values kept on the device.
///
/// Never store tokens or personal data here: that belongs in secure storage.
abstract interface class KeyValueStore {
  String? getString(String key);

  Future<void> setString(String key, String value);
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
}
