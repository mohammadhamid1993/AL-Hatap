import 'package:admin_app/app.dart';
import 'package:admin_app/state.dart';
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

extension AdminAppTester on WidgetTester {
  Future<void> pumpApp(
    FakeServer server, {
    Size size = phone,
    String? location,
    String language = 'ar',
    double textScale = 1,
    FakeDevice? device,
    KeyValueStore? kept,
  }) async {
    view.devicePixelRatio = 1;
    view.physicalSize = size;
    platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(view.reset);
    addTearDown(platformDispatcher.clearTextScaleFactorTestValue);
    final store = kept ?? InMemoryStore();
    await store.setString('settings.language', language);
    await pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        retry: (_, _) => null,
        overrides: [
          keyValueStoreProvider.overrideWithValue(store),
          configStatusProvider.overrideWithValue(ready),
          deviceServicesProvider.overrideWithValue(device ?? FakeDevice()),
          authRepositoryProvider.overrideWithValue(FakeAuth(server)),
          adminAuthRepositoryProvider.overrideWithValue(FakeAdminAuth(server)),
          catalogRepositoryProvider.overrideWithValue(FakeCatalog(server)),
          bookingRepositoryProvider.overrideWithValue(FakeBookings(server)),
          panelCatalogRepositoryProvider.overrideWithValue(
            FakePanelCatalog(server),
          ),
          operationsRepositoryProvider.overrideWithValue(
            FakeOperations(server),
          ),
          commentRepositoryProvider.overrideWithValue(FakeComments(server)),
          changesRepositoryProvider.overrideWithValue(FakeChanges(server)),
          centreRepositoryProvider.overrideWithValue(FakeCentre(server)),
        ],
        child: AdminApp(initialLocation: location),
      ),
    );
    await settle();
  }

  /// A button keeps turning while the dialog it opened waits for an answer, so
  /// waiting for everything to stop would never end.
  Future<void> settle() async {
    for (var i = 0; i < 12; i++) {
      await pump(const Duration(milliseconds: 100));
    }
  }

  String get heading =>
      widgetList<PageFrame>(find.byType(PageFrame)).last.title;

  /// Scrolls to it first, as a person would.
  Future<void> click(Finder finder) async {
    await scrollTo(finder);
    await tap(finder);
    await settle();
  }

  Future<void> clickText(String text) => click(find.text(text).last);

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
    await ensureVisible(finder);
    await settle();
  }

  Future<void> fill(String label, String text) async {
    final field = find.widgetWithText(TextFormField, label);
    await scrollTo(field);
    await enterText(field, text);
    // The page scrolls to the caret.
    await settle();
  }
}
