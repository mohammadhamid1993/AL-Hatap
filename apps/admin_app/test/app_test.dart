import 'package:admin_app/app.dart';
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
        child: AdminApp(initialLocation: location),
      ),
    );
    await tester.pumpAndSettle();
  }

  String heading(WidgetTester tester) =>
      tester.widget<PageFrame>(find.byType(PageFrame)).title;

  const sections = {
    '/bookings': 'الحجوزات',
    '/orders': 'الطلبات',
    '/services': 'الخدمات',
    '/products': 'المنتجات',
    '/inventory': 'المخزون',
    '/customers': 'العملاء',
    '/offers': 'العروض',
    '/reports': 'التقارير',
    '/settings': 'الإعدادات',
  };

  testWidgets('side navigation opens every section on desktop', (tester) async {
    await pump(tester, size: desktop);
    expect(heading(tester), 'لوحة المتابعة');

    for (final section in sections.values) {
      await tester.tap(find.text(section).first);
      await tester.pumpAndSettle();
      expect(heading(tester), section);
    }
  });

  testWidgets('collapsed navigation is labelled for tooltips and readers', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, size: tablet);

    for (final section in sections.values) {
      expect(find.bySemanticsLabel(section), findsOneWidget);
      await tester.tap(
        find.byWidgetPredicate((w) => w is Tooltip && w.message == section),
      );
      await tester.pumpAndSettle();
      expect(heading(tester), section);
    }
    semantics.dispose();
  });

  testWidgets('the drawer navigates and closes on phones', (tester) async {
    await pump(tester);
    for (final section in sections.values) {
      await tester.tap(find.byType(DrawerButton));
      await tester.pumpAndSettle();
      final item = find.descendant(
        of: find.byType(Drawer),
        matching: find.text(section),
      );
      await tester.ensureVisible(item);
      await tester.tap(item);
      await tester.pumpAndSettle();
      expect(find.byType(Drawer), findsNothing);
      expect(heading(tester), section);
    }
  });

  testWidgets('no page overflows in any size, language or large text', (
    tester,
  ) async {
    for (final location in ['/', ...sections.keys, '/missing']) {
      for (final size in [phone, tablet, const Size(1024, 600), desktop]) {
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
    expect(heading(tester), 'لوحة المتابعة');
  });
}
