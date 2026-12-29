import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:flutter/widgets.dart';
import 'package:web/web.dart' as web;

extension type _Turnstile._(JSObject _) implements JSObject {
  external String render(web.HTMLElement container, JSObject options);
  external void remove(String id);
}

const _script =
    'https://challenges.cloudflare.com/turnstile/v0/api.js?render=explicit';

Future<_Turnstile>? _loading;

Future<_Turnstile> _load() async {
  final script = web.HTMLScriptElement()
    ..src = _script
    ..async = true;
  web.document.head!.append(script);
  await Future.any([
    script.onLoad.first,
    script.onError.first.then((_) => throw StateError('not loaded')),
  ]);
  return globalContext['turnstile']! as _Turnstile;
}

/// Cloudflare's proof that a person is asking. Shows something only when it
/// has a question. Null when it cannot be reached; the server then refuses.
Future<String?> askTurnstile(
  BuildContext context,
  String siteKey, {
  required String language,
}) async {
  final container = web.HTMLDivElement();
  container.style
    ..position = 'fixed'
    ..left = '50%'
    ..top = '50%'
    ..transform = 'translate(-50%, -50%)'
    ..zIndex = '2147483647';
  final answer = Completer<String?>();
  void finish(String? token) {
    if (!answer.isCompleted) answer.complete(token);
  }

  _Turnstile? turnstile;
  String? id;
  try {
    turnstile = await (_loading ??= _load());
    web.document.body!.append(container);
    final options =
        {
              'sitekey': siteKey,
              'language': language,
              'appearance': 'interaction-only',
            }.jsify()!
            as JSObject;
    options['callback'] = ((String token) => finish(token)).toJS;
    options['error-callback'] = ((JSAny? _) {
      finish(null);
      return true;
    }).toJS;
    options['timeout-callback'] = (() => finish(null)).toJS;
    id = turnstile.render(container, options);
    return await answer.future.timeout(
      const Duration(minutes: 2),
      onTimeout: () => null,
    );
  } on Object {
    if (turnstile == null) _loading = null;
    return null;
  } finally {
    if (id != null) turnstile?.remove(id);
    container.remove();
  }
}
