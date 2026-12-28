import 'package:design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import 'fakes.dart';
import 'harness.dart';

void main() {
  late FakeServer server;
  setUp(() => server = FakeServer());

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
    await tester.pumpApp(server, size: desktop);
    expect(tester.heading, 'لوحة المتابعة');

    for (final section in sections.values) {
      await tester.tap(find.text(section).first);
      await tester.pumpAndSettle();
      expect(tester.heading, section);
    }
  });

  testWidgets('collapsed navigation is labelled for tooltips and readers', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await tester.pumpApp(server, size: tablet);

    for (final section in sections.values) {
      expect(find.bySemanticsLabel(section), findsOneWidget);
      await tester.tap(
        find.byWidgetPredicate((w) => w is Tooltip && w.message == section),
      );
      await tester.pumpAndSettle();
      expect(tester.heading, section);
    }
    semantics.dispose();
  });

  testWidgets('the drawer navigates and closes on phones', (tester) async {
    await tester.pumpApp(server);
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
      expect(tester.heading, section);
    }
  });

  testWidgets('an unknown address offers a working way home', (tester) async {
    await tester.pumpApp(server, location: '/does-not-exist');
    expect(find.byType(NotFoundScreen), findsOneWidget);

    await tester.tap(find.text('العودة إلى الرئيسية'));
    await tester.pumpAndSettle();
    expect(tester.heading, 'لوحة المتابعة');
  });

  for (final location in [
    '/',
    ...sections.keys,
    '/bookings/view/booking',
    '/bookings/view/gone',
    '/orders/view/order',
    '/orders/view/order/invoice',
    '/services/new',
    '/services/view/oil',
    '/products/new',
    '/products/categories',
    '/products/view/filter',
    '/inventory/view/filter',
    '/customers/view/ali',
    '/customers/password-requests',
    '/customers/reviews',
    '/offers/coupons',
    '/offers/coupons/new',
    '/offers/coupons/view/coupon',
    '/offers/new',
    '/offers/view/offer',
    '/settings/centre',
    '/settings/booking',
    '/settings/delivery',
    '/settings/vehicles',
    '/settings/notifications',
    '/settings/log',
    '/missing',
  ]) {
    testWidgets('$location fits every size, language and text size', (
      tester,
    ) async {
      for (final (size, language, textScale) in [
        (const Size(320, 568), 'ar', 2.0),
        (const Size(320, 568), 'en', 2.0),
        (phone, 'ar', 1.0),
        (tablet, 'en', 2.0),
        (const Size(1024, 600), 'ar', 1.0),
        (desktop, 'en', 1.0),
      ]) {
        await tester.pumpApp(
          server,
          size: size,
          location: location,
          language: language,
          textScale: textScale,
        );
        final page = find.byType(PageFrame);
        if (page.evaluate().isNotEmpty) {
          for (var i = 0; i < 8; i++) {
            await tester.drag(page.last, const Offset(0, -500));
            await tester.pump();
          }
        }
        expect(
          tester.takeException(),
          isNull,
          reason: '$size $language x$textScale',
        );
      }
    });
  }
}
