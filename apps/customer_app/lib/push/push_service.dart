import 'push_native.dart' if (dart.library.js_interop) 'push_web.dart';

/// Where push notifications stand on this device.
enum PushStatus {
  /// Not set up in this build.
  unavailable,

  /// Not possible in this browser.
  unsupported,

  /// The service refused to start or is out of reach.
  failed,
  off,

  /// Refused in the system's or browser's settings, where only the person can
  /// change it.
  blocked,
  on,
}

/// Called with a tapped notification's `type` and `entity_id`.
typedef PushTapped = void Function(String? type, String? entityId);

/// OneSignal, behind what the app needs of it. The mobile plugin has no web
/// side, so browsers use OneSignal's own script.
abstract interface class PushService {
  factory PushService() = OneSignalPushService;

  /// Browsers open the notification's address themselves and never call
  /// [onTapped].
  Future<void> start(String appId, {required PushTapped onTapped});

  /// Ties this device to an account, or frees it from one.
  Future<void> identify(String? userId);

  Future<void> setLanguage(String code);

  Future<PushStatus> status();

  /// Whether the system already lets this app show notifications.
  bool get isAllowed;

  /// Whether the system only asks as the answer to a tap.
  bool get needsTap;

  /// Asks for permission when it was not given yet.
  Future<void> enable();

  Future<void> disable();
}
