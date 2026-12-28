import 'dart:convert';

enum AppEnvironment { development, staging, production }

/// Public client configuration, injected with `--dart-define-from-file`.
///
/// Everything here ends up readable inside the shipped app, so only values
/// that are safe to publish may ever be added.
final class AppConfig {
  const AppConfig({
    required this.environment,
    required this.supabaseUrl,
    required this.supabasePublishableKey,
    required this.oneSignalAppId,
    this.mapTileUrl = defaultMapTileUrl,
    this.turnstileSiteKey,
  });

  /// OpenStreetMap's own servers. Fine for light use, with no guarantee: see
  /// docs/INTEGRATION_PLAN.md.
  static const defaultMapTileUrl =
      'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  final AppEnvironment environment;
  final Uri supabaseUrl;
  final String supabasePublishableKey;

  /// Null until push notifications are set up.
  final String? oneSignalAppId;

  /// Template with `{z}`, `{x}` and `{y}`.
  final String mapTileUrl;

  /// Cloudflare's check against robots at sign-in. Null while it is off.
  final String? turnstileSiteKey;
}

sealed class ConfigStatus {
  const ConfigStatus();
}

final class ConfigReady extends ConfigStatus {
  const ConfigReady(this.config);

  final AppConfig config;
}

/// No backend has been configured for this build.
final class ConfigMissing extends ConfigStatus {
  const ConfigMissing();
}

/// Configuration was supplied but cannot be used.
///
/// Carries only the offending key names, never their values.
final class ConfigInvalid extends ConfigStatus {
  const ConfigInvalid(this.keys);

  final List<String> keys;
}

abstract final class ConfigKeys {
  static const environment = 'APP_ENV';
  static const supabaseUrl = 'SUPABASE_URL';
  static const supabasePublishableKey = 'SUPABASE_PUBLISHABLE_KEY';
  static const oneSignalAppId = 'ONESIGNAL_APP_ID';
  static const mapTileUrl = 'MAP_TILE_URL';
  static const turnstileSiteKey = 'TURNSTILE_SITE_KEY';
}

/// Reads the values compiled into this build.
ConfigStatus readBuildConfig() => parseConfig(const {
  ConfigKeys.environment: String.fromEnvironment(ConfigKeys.environment),
  ConfigKeys.supabaseUrl: String.fromEnvironment(ConfigKeys.supabaseUrl),
  ConfigKeys.supabasePublishableKey: String.fromEnvironment(
    ConfigKeys.supabasePublishableKey,
  ),
  ConfigKeys.oneSignalAppId: String.fromEnvironment(ConfigKeys.oneSignalAppId),
  ConfigKeys.mapTileUrl: String.fromEnvironment(ConfigKeys.mapTileUrl),
  ConfigKeys.turnstileSiteKey: String.fromEnvironment(
    ConfigKeys.turnstileSiteKey,
  ),
});

ConfigStatus parseConfig(Map<String, String> values) {
  String read(String key) => (values[key] ?? '').trim();

  final urlText = read(ConfigKeys.supabaseUrl);
  final key = read(ConfigKeys.supabasePublishableKey);
  final oneSignalAppId = read(ConfigKeys.oneSignalAppId);
  final mapTileUrl = read(ConfigKeys.mapTileUrl);
  final turnstileSiteKey = read(ConfigKeys.turnstileSiteKey);

  if (urlText.isEmpty && key.isEmpty && oneSignalAppId.isEmpty) {
    return const ConfigMissing();
  }

  final environment = AppEnvironment.values
      .where((e) => e.name == read(ConfigKeys.environment))
      .firstOrNull;
  final url = Uri.tryParse(urlText);

  final invalid = [
    if (environment == null) ConfigKeys.environment,
    if (url == null || !_isAllowedUrl(url, environment)) ConfigKeys.supabaseUrl,
    if (key.isEmpty || isPrivilegedSupabaseKey(key))
      ConfigKeys.supabasePublishableKey,
    if (oneSignalAppId.isNotEmpty && !_uuid.hasMatch(oneSignalAppId))
      ConfigKeys.oneSignalAppId,
    if (mapTileUrl.isNotEmpty && !_isTileTemplate(mapTileUrl))
      ConfigKeys.mapTileUrl,
  ];
  if (invalid.isNotEmpty || environment == null || url == null) {
    return ConfigInvalid(List.unmodifiable(invalid));
  }

  return ConfigReady(
    AppConfig(
      environment: environment,
      supabaseUrl: url,
      supabasePublishableKey: key,
      oneSignalAppId: oneSignalAppId.isEmpty ? null : oneSignalAppId,
      mapTileUrl: mapTileUrl.isEmpty ? AppConfig.defaultMapTileUrl : mapTileUrl,
      turnstileSiteKey: turnstileSiteKey.isEmpty ? null : turnstileSiteKey,
    ),
  );
}

/// Whether [key] is a Supabase key that bypasses RLS and so must stay on the
/// server: `sb_secret_…`, or a legacy JWT whose role is not `anon`.
bool isPrivilegedSupabaseKey(String key) {
  if (key.startsWith('sb_secret_')) return true;

  final parts = key.split('.');
  if (parts.length != 3) return false;
  try {
    final payload = jsonDecode(
      utf8.decode(base64Url.decode(base64Url.normalize(parts[1]))),
    );
    return payload is! Map || payload['role'] != 'anon';
  } on FormatException {
    // JWT-shaped but unreadable: refuse rather than guess.
    return true;
  }
}

bool _isTileTemplate(String url) =>
    url.startsWith('https://') && ['{z}', '{x}', '{y}'].every(url.contains);

const _localHosts = {'localhost', '127.0.0.1', '10.0.2.2'};

bool _isAllowedUrl(Uri url, AppEnvironment? environment) {
  if (url.host.isEmpty) return false;
  if (url.isScheme('https')) return true;
  return environment == AppEnvironment.development &&
      url.isScheme('http') &&
      _localHosts.contains(url.host);
}

final _uuid = RegExp(
  r'^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$',
  caseSensitive: false,
);
