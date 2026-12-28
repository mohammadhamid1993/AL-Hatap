import 'package:customer_app/app.dart';
import 'package:customer_app/install/install_prompt.dart';
import 'package:customer_app/push/push_controller.dart';
import 'package:customer_app/push/push_invitation.dart';
import 'package:customer_app/sound/sounds.dart';
import 'package:customer_app/state.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart';

import 'fakes.dart';

const phone = Size(360, 740);
const tablet = Size(800, 1100);
const desktop = Size(1400, 900);

extension CustomerAppTester on WidgetTester {
  Future<void> pumpApp(
    FakeServer server, {
    Size size = phone,
    String? location,
    String language = 'ar',
    double textScale = 1,
    FakeDevice? device,
    FakePush? push,
    FakeInstall? install,
    FakeSounds? sounds,
    bool suggestions = false,
  }) async {
    view.devicePixelRatio = 1;
    view.physicalSize = size;
    platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(view.reset);
    addTearDown(platformDispatcher.clearTextScaleFactorTestValue);
    final store = InMemoryStore();
    await store.setString('settings.language', language);
    if (!suggestions) {
      await store.setString(
        PushInvitation.storeKey,
        DateTime.now().toIso8601String(),
      );
    }
    await pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        retry: (_, _) => null,
        overrides: [
          keyValueStoreProvider.overrideWithValue(store),
          configStatusProvider.overrideWithValue(ready),
          deviceServicesProvider.overrideWithValue(device ?? FakeDevice()),
          pushServiceProvider.overrideWithValue(push ?? FakePush()),
          soundPlayerProvider.overrideWithValue(sounds ?? FakeSounds()),
          installServiceProvider.overrideWithValue(install ?? FakeInstall()),
          authRepositoryProvider.overrideWithValue(FakeAuth(server)),
          catalogRepositoryProvider.overrideWithValue(FakeCatalog(server)),
          customerRepositoryProvider.overrideWithValue(FakeCustomer(server)),
          bookingRepositoryProvider.overrideWithValue(FakeBookings(server)),
          orderRepositoryProvider.overrideWithValue(FakeOrders(server)),
          commentRepositoryProvider.overrideWithValue(FakeComments(server)),
          changesRepositoryProvider.overrideWithValue(FakeChanges(server)),
        ],
        child: CustomerApp(initialLocation: location),
      ),
    );
    await pumpAndSettle();
  }

  String get heading =>
      widgetList<PageFrame>(find.byType(PageFrame)).last.title;

  /// Scrolls to it first, as a person would.
  Future<void> click(Finder finder) async {
    await scrollTo(finder);
    await tap(finder);
    await pumpAndSettle();
  }

  Future<void> clickText(String text) async {
    final all = find.text(text);
    if (all.evaluate().isEmpty) await scrollTo(all);
    await click(all.last);
  }

  Future<void> scrollTo(Finder finder) async {
    if (finder.evaluate().isEmpty) {
      await scrollUntilVisible(
        finder,
        200,
        scrollable: find
            .descendant(
              of: find.byType(PageFrame).last,
              matching: find.byType(Scrollable),
            )
            .first,
      );
    }
    // In the middle, clear of the band and the bottom bar.
    await Scrollable.ensureVisible(element(finder), alignment: 0.5);
    await pumpAndSettle();
  }

  Future<void> fill(String label, String text) async {
    final field = find.widgetWithText(TextFormField, label);
    await scrollTo(field);
    await enterText(field, text);
  }
}
