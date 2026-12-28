import 'package:onesignal_flutter/onesignal_flutter.dart';

import 'push_service.dart';

class OneSignalPushService implements PushService {
  @override
  Future<void> start(String appId, {required PushTapped onTapped}) async {
    await OneSignal.initialize(appId);
    OneSignal.Notifications.addClickListener((event) {
      final data = event.notification.additionalData;
      onTapped(data?['type'] as String?, data?['entity_id'] as String?);
    });
  }

  @override
  Future<void> identify(String? userId) =>
      userId == null ? OneSignal.logout() : OneSignal.login(userId);

  @override
  Future<void> setLanguage(String code) => OneSignal.User.setLanguage(code);

  @override
  Future<PushStatus> status() async {
    if (OneSignal.Notifications.permission) {
      return OneSignal.User.pushSubscription.optedIn ?? false
          ? PushStatus.on
          : PushStatus.off;
    }
    return await OneSignal.Notifications.canRequest()
        ? PushStatus.off
        : PushStatus.blocked;
  }

  @override
  bool get isAllowed => OneSignal.Notifications.permission;

  @override
  bool get needsTap => false;

  @override
  Future<void> enable() async {
    await OneSignal.Notifications.requestPermission(false);
    await OneSignal.User.pushSubscription.optIn();
  }

  @override
  Future<void> disable() => OneSignal.User.pushSubscription.optOut();
}
