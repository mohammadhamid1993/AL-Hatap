import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:web/web.dart' as web;

import 'push_service.dart';

extension type _Sdk._(JSObject _) implements JSObject {
  external JSPromise<JSAny?> init(JSObject options);
  external JSPromise<JSAny?> login(String externalId);
  external JSPromise<JSAny?> logout();
  @JS('User')
  external _User get user;
  @JS('Notifications')
  external _Notifications get notifications;
}

extension type _User._(JSObject _) implements JSObject {
  external void setLanguage(String code);
  @JS('PushSubscription')
  external _Subscription get subscription;
}

extension type _Subscription._(JSObject _) implements JSObject {
  external bool? get optedIn;
  external JSPromise<JSAny?> optIn();
  external JSPromise<JSAny?> optOut();
}

extension type _Notifications._(JSObject _) implements JSObject {
  external bool isPushSupported();
}

class OneSignalPushService implements PushService {
  static const _script =
      'https://cdn.onesignal.com/sdks/web/v16/OneSignalSDK.page.js';

  /// Stays null when a content blocker stops the script.
  _Sdk? _sdk;

  @override
  Future<void> start(String appId, {required PushTapped onTapped}) async {
    final loaded = Completer<_Sdk>();
    globalContext['OneSignalDeferred'] = [
      ((_Sdk sdk) => loaded.complete(sdk)).toJS,
    ].toJS;
    final script = web.HTMLScriptElement()
      ..src = _script
      ..async = true;
    unawaited(
      script.onError.first.then((_) {
        if (!loaded.isCompleted) loaded.completeError(StateError('not loaded'));
      }),
    );
    web.document.head!.append(script);

    final sdk = await loaded.future;
    await sdk
        .init(
          {
                'appId': appId,
                // Its own scope, away from the pages people visit.
                // The paths below, whatever kind of site the dashboard says.
                'serviceWorkerOverrideForTypical': true,
                'serviceWorkerPath': 'push/onesignal/OneSignalSDKWorker.js',
                'serviceWorkerParam': {'scope': '/push/onesignal/'},
              }.jsify()!
              as JSObject,
        )
        .toDart;
    _sdk = sdk;
  }

  @override
  Future<void> identify(String? userId) async {
    await (userId == null ? _sdk?.logout() : _sdk?.login(userId))?.toDart;
  }

  @override
  Future<void> setLanguage(String code) async => _sdk?.user.setLanguage(code);

  @override
  Future<PushStatus> status() async {
    final sdk = _sdk;
    if (sdk == null) return PushStatus.failed;
    if (!sdk.notifications.isPushSupported()) return PushStatus.unsupported;
    return switch (web.Notification.permission) {
      'denied' => PushStatus.blocked,
      'granted' when sdk.user.subscription.optedIn ?? false => PushStatus.on,
      _ => PushStatus.off,
    };
  }

  @override
  bool get isAllowed => web.Notification.permission == 'granted';

  @override
  bool get needsTap => true;

  @override
  Future<void> enable() async => _sdk?.user.subscription.optIn().toDart;

  @override
  Future<void> disable() async => _sdk?.user.subscription.optOut().toDart;
}
