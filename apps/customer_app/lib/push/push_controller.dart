import 'dart:async';

import 'package:core/core.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import '../l10n/customer_l10n.dart';
import '../routes.dart';
import 'push_service.dart';

final pushServiceProvider = Provider<PushService>((ref) => PushService());

final pushProvider = AsyncNotifierProvider<PushController, PushStatus>(
  PushController.new,
);

/// Keeps push notifications tied to whoever is signed in. When OneSignal is out
/// of reach the app works as before: every notification is also in its list.
class PushController extends AsyncNotifier<PushStatus> {
  PushService get _service => ref.read(pushServiceProvider);

  /// Set by the app, which owns the router.
  void Function(String location)? openPage;

  /// What identifies the device must follow the account in order.
  Future<void> _last = Future.value();

  @override
  Future<PushStatus> build() async {
    final appId = switch (ref.watch(configStatusProvider)) {
      ConfigReady(:final config) => config.oneSignalAppId,
      _ => null,
    };
    if (appId == null) return PushStatus.unavailable;
    try {
      await _service.start(
        appId,
        onTapped: (type, id) {
          final page = notificationRoute(NotificationType.of(type), id);
          if (page != null) openPage?.call(page);
        },
      );
      ref
        ..listen(
          userIdProvider,
          (_, id) => _inOrder(() => _service.identify(id)),
          fireImmediately: true,
        )
        ..listen(
          languageControllerProvider,
          (_, language) => _inOrder(() => _service.setLanguage(language.code)),
          fireImmediately: true,
        );
      return await _service.status();
    } on Object catch (error, stackTrace) {
      _report(error, stackTrace);
      return PushStatus.failed;
    }
  }

  void _inOrder(Future<void> Function() action) {
    _last = _last.then((_) => action()).catchError(_report);
  }

  static void _report(Object error, StackTrace stackTrace) =>
      FlutterError.reportError(
        FlutterErrorDetails(
          exception: error,
          stack: stackTrace,
          library: 'push notifications',
        ),
      );

  /// Set while the person wants no notifications on this device.
  static const _refusedKey = 'push.refused';

  Future<void> enable() => _change(_service.enable, refused: false);

  Future<void> disable() => _change(_service.disable, refused: true);

  Future<void> _change(
    Future<void> Function() action, {
    required bool refused,
  }) async {
    await ref
        .read(keyValueStoreProvider)
        .setString(_refusedKey, refused ? 'yes' : '');
    await action();
    state = AsyncData(await _service.status());
  }

  /// Turns notifications on without a word where the system allows it already,
  /// or lets the system ask. True when only a tap can do it.
  Future<bool> turnOnOrAsk() async {
    if (await future != PushStatus.off ||
        ref.read(keyValueStoreProvider).getString(_refusedKey) == 'yes') {
      return false;
    }
    if (_service.needsTap && !_service.isAllowed) return true;
    await enable();
    return false;
  }

  /// The person may be back from the system's settings.
  Future<void> refresh() async {
    switch (state.value) {
      case PushStatus.off || PushStatus.blocked || PushStatus.on:
        state = AsyncData(await _service.status());
      case _:
    }
  }
}

/// Offers push notifications next to what they would be about. Hidden once they
/// are on, unless [always].
class PushCard extends ConsumerWidget {
  const PushCard({this.always = false, super.key});

  final bool always;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = CustomerL10n.of(context);
    final push = ref.watch(pushProvider.notifier);
    final status = ref.watch(pushProvider).value;
    final (text, label, action) = switch (status) {
      PushStatus.off => (l10n.pushOffer, l10n.pushEnable, push.enable),
      PushStatus.blocked => (l10n.pushBlocked, null, null),
      PushStatus.failed when always => (l10n.pushFailed, null, null),
      PushStatus.unsupported when always => (l10n.pushUnsupported, null, null),
      PushStatus.on when always => (
        l10n.pushOn,
        l10n.pushDisable,
        push.disable,
      ),
      _ => (null, null, null),
    };
    if (text == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.md),
      child: PaddedCard(
        children: [
          Row(
            spacing: Spacing.md,
            children: [
              Icon(
                status == PushStatus.failed || status == PushStatus.unsupported
                    ? Icons.notifications_off_outlined
                    : Icons.notifications_active_outlined,
              ),
              Expanded(child: Text(text)),
            ],
          ),
          if (label != null)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: ActionButton(
                label: label,
                style: status == PushStatus.off
                    ? ActionStyle.filled
                    : ActionStyle.text,
                onPressed: action!,
              ),
            ),
        ],
      ),
    );
  }
}
