import 'package:core/core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

Future<SupabaseClient> openSupabase(AppConfig config) async {
  final supabase = await Supabase.initialize(
    url: config.supabaseUrl.toString(),
    publishableKey: config.supabasePublishableKey,
    httpClient: _TimeoutClient(http.Client()),
    debug: false,
    authOptions: FlutterAuthClientOptions(
      // Browsers offer nothing safer than the default storage.
      localStorage: kIsWeb ? null : const SecureSessionStorage(),
      // Nobody signs in through links here, so a link must not carry a session.
      detectSessionInUri: false,
    ),
  );
  return supabase.client;
}

/// Keeps the session in the Keychain or behind the Android Keystore.
class SecureSessionStorage extends LocalStorage {
  const SecureSessionStorage([this._storage = const FlutterSecureStorage()]);

  static const _key = 'session';

  final FlutterSecureStorage _storage;

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> hasAccessToken() async => await accessToken() != null;

  @override
  Future<String?> accessToken() async {
    try {
      return await _storage.read(key: _key);
    } on PlatformException {
      // The key is gone, for example after restoring a backup on another
      // phone. The stored value is useless now: start signed out.
      await _storage.delete(key: _key);
      return null;
    }
  }

  @override
  Future<void> persistSession(String persistSessionString) =>
      _storage.write(key: _key, value: persistSessionString);

  @override
  Future<void> removePersistedSession() => _storage.delete(key: _key);
}

/// Weak connections can hang for minutes; give up in time to say so.
class _TimeoutClient extends http.BaseClient {
  _TimeoutClient(this._inner);

  final http.Client _inner;

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) =>
      _inner.send(request).timeout(const Duration(seconds: 25));

  @override
  void close() => _inner.close();
}
