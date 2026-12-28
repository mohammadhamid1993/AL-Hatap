export 'install_native.dart' if (dart.library.js_interop) 'install_web.dart';

/// How this device can put the website on its home screen.
enum InstallWay {
  /// Already installed, or there is no way we know of.
  none,

  /// The browser shows its own question.
  direct,

  /// By hand, from the browser's menus.
  ios,
  android,

  /// Inside another app, such as Facebook: a real browser is needed first.
  inApp,
}

abstract interface class InstallService {
  InstallWay get way;

  /// Shows the browser's question. True when the person agreed.
  Future<bool> install();
}
