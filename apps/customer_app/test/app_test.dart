import 'package:customer_app/app.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart';

const phone = Size(360, 740);
const tablet = Size(800, 1100);
const desktop = Size(1400, 900);

void main() {
  Future<void> pump(
    WidgetTester tester, {
    Size size = phone,
    String? location,
    String language = 'ar',
    double textScale = 1,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = size;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final store = InMemoryStore();
    await store.setString('settings.language', language);
    await tester.pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        overrides: [keyValueStoreProvider.overrideWithValue(store)],
        child: CustomerApp(initialLocation: location),
      ),
    );
    await tester.pumpAndSettle();
  }

  String heading(WidgetTester tester) =>
      tester.widget<PageFrame>(find.byType(PageFrame)).title;

  const tabs = ['الخدمات', 'المتجر', 'حجوزاتي', 'حسابي'];

  testWidgets('bottom bar opens every tab on phones', (tester) async {
    await pump(tester);
    expect(heading(tester), 'أهلًا بك');

    for (final tab in tabs) {
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text(tab),
        ),
      );
      await tester.pumpAndSettle();
      expect(heading(tester), tab);
    }
  });

  testWidgets('side navigation opens every tab on wide windows', (
    tester,
  ) async {
    await pump(tester, size: desktop);
    expect(find.byType(NavigationBar), findsNothing);

    for (final tab in tabs) {
      await tester.tap(find.text(tab).first);
      await tester.pumpAndSettle();
      expect(heading(tester), tab);
    }
  });

  testWidgets('home shortcuts lead to their tabs', (tester) async {
    await pump(tester);
    await tester.tap(find.text('تصفّح الخدمات'));
    await tester.pumpAndSettle();
    expect(heading(tester), 'الخدمات');

    await pump(tester);
    await tester.tap(find.text('افتح المتجر'));
    await tester.pumpAndSettle();
    expect(heading(tester), 'المتجر');
  });

  testWidgets('settings opened by link still has a way back', (tester) async {
    await pump(tester, location: '/account/settings');
    expect(heading(tester), 'الإعدادات');

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(heading(tester), 'حسابي');

    await tester.tap(find.text('الإعدادات'));
    await tester.pumpAndSettle();
    expect(find.byType(SettingsPanel), findsOneWidget);
  });

  testWidgets('the open page survives a change of window size', (tester) async {
    await pump(tester, location: '/account/settings');
    tester.view.physicalSize = desktop;
    await tester.pumpAndSettle();

    expect(heading(tester), 'الإعدادات');
  });

  testWidgets('no page overflows in any size, language or large text', (
    tester,
  ) async {
    for (final location in [
      '/',
      '/services',
      '/store',
      '/bookings',
      '/account',
      '/account/settings',
      '/missing',
    ]) {
      for (final size in [const Size(320, 568), phone, tablet, desktop]) {
        for (final language in ['ar', 'en']) {
          for (final textScale in [1.0, 2.0]) {
            await pump(
              tester,
              size: size,
              location: location,
              language: language,
              textScale: textScale,
            );
            expect(
              tester.takeException(),
              isNull,
              reason: '$location $size $language x$textScale',
            );
          }
        }
      }
    }
  });

  testWidgets('an unknown address offers a working way home', (tester) async {
    await pump(tester, location: '/does-not-exist');
    expect(find.byType(NotFoundScreen), findsOneWidget);

    await tester.tap(find.text('العودة إلى الرئيسية'));
    await tester.pumpAndSettle();
    expect(heading(tester), 'أهلًا بك');
  });
}
