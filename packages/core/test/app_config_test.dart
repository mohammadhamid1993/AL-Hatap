import 'dart:convert';

import 'package:core/core.dart';
import 'package:test/test.dart';

String jwtWithRole(String role) {
  String part(Object json) => base64Url.encode(utf8.encode(jsonEncode(json)));
  return '${part({'alg': 'HS256'})}.${part({'role': role})}.signature';
}

void main() {
  const valid = {
    ConfigKeys.environment: 'production',
    ConfigKeys.supabaseUrl: 'https://project.supabase.co',
    ConfigKeys.supabasePublishableKey: 'sb_publishable_example',
    ConfigKeys.oneSignalAppId: '00000000-0000-4000-8000-000000000000',
  };

  List<String> invalidKeys(Map<String, String> overrides) =>
      switch (parseConfig({...valid, ...overrides})) {
        ConfigInvalid(:final keys) => keys,
        final other => fail('Expected ConfigInvalid, got $other'),
      };

  test('accepts a complete configuration', () {
    final status = parseConfig(valid);

    expect(status, isA<ConfigReady>());
    final config = (status as ConfigReady).config;
    expect(config.environment, AppEnvironment.production);
    expect(config.supabaseUrl.host, 'project.supabase.co');
  });

  test('OneSignal is optional', () {
    final status = parseConfig({...valid, ConfigKeys.oneSignalAppId: ''});

    expect((status as ConfigReady).config.oneSignalAppId, isNull);
  });

  test('the robot check is off without a key', () {
    String? key(Map<String, String> values) =>
        (parseConfig({...valid, ...values}) as ConfigReady)
            .config
            .turnstileSiteKey;
    expect(key(const {}), isNull);
    expect(key({ConfigKeys.turnstileSiteKey: '0x4AAA'}), '0x4AAA');
  });

  test('a build without backend values is reported as missing', () {
    expect(parseConfig(const {}), isA<ConfigMissing>());
    expect(
      parseConfig(const {ConfigKeys.environment: 'development'}),
      isA<ConfigMissing>(),
    );
  });

  test('a partially filled configuration is invalid, not missing', () {
    expect(invalidKeys({ConfigKeys.supabasePublishableKey: ''}), [
      ConfigKeys.supabasePublishableKey,
    ]);
  });

  test('rejects an unknown environment', () {
    expect(invalidKeys({ConfigKeys.environment: 'prod'}), [
      ConfigKeys.environment,
    ]);
  });

  test('requires https outside local development', () {
    const local = {ConfigKeys.supabaseUrl: 'http://localhost:54321'};
    expect(invalidKeys(local), [ConfigKeys.supabaseUrl]);
    expect(
      invalidKeys({
        ConfigKeys.environment: 'development',
        ConfigKeys.supabaseUrl: 'http://example.com',
      }),
      [ConfigKeys.supabaseUrl],
    );
    expect(
      parseConfig({...valid, ...local, ConfigKeys.environment: 'development'}),
      isA<ConfigReady>(),
    );
  });

  test('refuses keys that bypass RLS', () {
    for (final key in [
      'sb_secret_example',
      jwtWithRole('service_role'),
      'not.a.jwt',
    ]) {
      expect(invalidKeys({ConfigKeys.supabasePublishableKey: key}), [
        ConfigKeys.supabasePublishableKey,
      ]);
    }
    expect(isPrivilegedSupabaseKey(jwtWithRole('anon')), isFalse);
  });

  test('rejects a malformed OneSignal app id', () {
    expect(invalidKeys({ConfigKeys.oneSignalAppId: 'os_v2_app_secret'}), [
      ConfigKeys.oneSignalAppId,
    ]);
  });
}
