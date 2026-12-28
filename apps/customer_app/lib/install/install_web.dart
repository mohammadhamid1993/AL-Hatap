import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

import 'install_service.dart';

extension type _InstallEvent._(JSObject _) implements JSObject {
  external JSPromise<JSAny?> prompt();
  external JSPromise<_Choice> get userChoice;
}

extension type _Choice._(JSObject _) implements JSObject {
  external String get outcome;
}

class DeviceInstallService implements InstallService {
  /// Kept by flutter_bootstrap.js, as it can come before the app has started.
  static const _event = 'installEvent';

  @override
  InstallWay get way {
    final navigator = web.window.navigator;
    final isInstalled =
        web.window.matchMedia('(display-mode: standalone)').matches ||
        (navigator as JSObject)['standalone'].dartify() == true;
    if (isInstalled) return InstallWay.none;
    if (globalContext[_event].isA<JSObject>()) return InstallWay.direct;

    final agent = navigator.userAgent;
    bool has(String pattern) => RegExp(pattern).hasMatch(agent);
    // An iPad introduces itself as a Mac.
    final ios =
        has('iPhone|iPad|iPod') ||
        (has('Macintosh') && navigator.maxTouchPoints > 1);
    if (!ios && !has('Android')) return InstallWay.none;
    if (has('FBAN|FBAV|Instagram|TikTok|musical_ly|Snapchat|Line/|; wv[)]')) {
      return InstallWay.inApp;
    }
    return ios ? InstallWay.ios : InstallWay.android;
  }

  @override
  Future<bool> install() async {
    final event = globalContext[_event] as _InstallEvent?;
    if (event == null) return false;
    // The browser accepts each event once, and sends another when it wants to.
    globalContext[_event] = null;
    await event.prompt().toDart;
    return (await event.userChoice.toDart).outcome == 'accepted';
  }
}
