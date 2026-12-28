import 'dart:convert';
import 'dart:io';

/// Usage: `dart tool/web_headers.dart customer|admin CONFIG HEADERS`
///
/// Adds the Content-Security-Policy, which depends on the addresses this build
/// was configured with.
void main(List<String> arguments) {
  final [app, configPath, headersPath] = arguments;
  final config =
      jsonDecode(File(configPath).readAsStringSync()) as Map<String, dynamic>;
  String read(String key) => (config[key] as String? ?? '').trim();

  final supabase = Uri.tryParse(read('SUPABASE_URL'));
  final isCustomer = app == 'customer';
  final tiles = Uri.tryParse(
    read('MAP_TILE_URL').isEmpty
        ? 'https://tile.openstreetmap.org/'
        : read('MAP_TILE_URL').replaceAll(RegExp('[{}]'), ''),
  );
  final push = isCustomer && read('ONESIGNAL_APP_ID').isNotEmpty;

  final captcha = read('TURNSTILE_SITE_KEY').isNotEmpty;
  const turnstile = 'https://challenges.cloudflare.com';

  final policy = {
    'default-src': ["'none'"],
    // CanvasKit is WebAssembly.
    'script-src': [
      "'self'",
      "'wasm-unsafe-eval'",
      if (push) ...['https://cdn.onesignal.com', 'https://api.onesignal.com'],
      if (captcha) turnstile,
    ],
    // Flutter writes its own style elements.
    'style-src': [
      "'self'",
      "'unsafe-inline'",
      if (push) 'https://onesignal.com',
    ],
    // Flutter fetches images and fonts itself. Google serves the letters that
    // the brand font lacks.
    'connect-src': [
      "'self'",
      'data:',
      'blob:',
      'https://fonts.gstatic.com',
      if (supabase != null && supabase.hasAuthority) ...[
        supabase.origin,
        // Live updates.
        '${supabase.isScheme('https') ? 'wss' : 'ws'}://${supabase.authority}',
      ],
      if (isCustomer && tiles != null) tiles.origin,
      if (push) ...['https://onesignal.com', 'https://*.onesignal.com'],
    ],
    'img-src': [
      "'self'",
      'data:',
      'blob:',
      if (supabase != null && supabase.hasAuthority) supabase.origin,
      if (isCustomer && tiles != null) tiles.origin,
      if (push) ...['https://onesignal.com', 'https://*.onesignal.com'],
    ],
    'font-src': ["'self'", 'data:', 'https://fonts.gstatic.com'],
    // The sounds of the customer app.
    if (isCustomer) 'media-src': ["'self'"],
    'worker-src': ["'self'", 'blob:'],
    'manifest-src': ["'self'"],
    // Printing an invoice uses a hidden frame.
    'frame-src': [
      if (!isCustomer) ...["'self'", 'blob:'],
      if (captcha) turnstile,
      if (isCustomer && !captcha) "'none'",
    ],
    'base-uri': ["'self'"],
    'form-action': ["'none'"],
    'frame-ancestors': ["'none'"],
  };
  final value = [
    for (final MapEntry(:key, value: sources) in policy.entries)
      '$key ${sources.join(' ')}',
  ].join('; ');

  final headers = File(headersPath);
  headers.writeAsStringSync(
    '${headers.readAsStringSync().trimRight()}\n'
    '  Content-Security-Policy: $value\n',
  );
}
