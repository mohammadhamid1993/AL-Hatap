import 'package:design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import 'fakes.dart';
import 'harness.dart';

void main() {
  late FakeServer server;
  setUp(() => server = FakeServer());

  const tabs = ['الخدمات', 'المتجر', 'حجوزاتي', 'حسابي'];

  testWidgets('bottom bar opens every tab on phones', (tester) async {
    await tester.pumpApp(server);
    expect(tester.heading, 'أهلًا بك');

    for (final tab in tabs) {
      await tester.tap(
        find.descendant(
          of: find.byType(NavigationBar),
          matching: find.text(tab),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.heading, tab);
    }
  });

  testWidgets('side navigation opens every tab on wide windows', (
    tester,
  ) async {
    await tester.pumpApp(server, size: desktop);
    expect(find.byType(NavigationBar), findsNothing);

    for (final tab in tabs) {
      await tester.tap(find.text(tab).first);
      await tester.pumpAndSettle();
      expect(tester.heading, tab);
    }
  });

  testWidgets('settings opened by link still has a way back', (tester) async {
    await tester.pumpApp(server, location: '/account/settings');
    expect(tester.heading, 'الإعدادات');

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(tester.heading, 'حسابي');

    await tester.clickText('الإعدادات');
    expect(find.byType(SettingsPanel), findsOneWidget);
  });

  testWidgets('the open page survives a change of window size', (tester) async {
    await tester.pumpApp(server, location: '/account/settings');
    tester.view.physicalSize = desktop;
    await tester.pumpAndSettle();
    expect(tester.heading, 'الإعدادات');
  });

  testWidgets('an unknown address offers a working way home', (tester) async {
    await tester.pumpApp(server, location: '/does-not-exist');
    expect(find.byType(NotFoundScreen), findsOneWidget);

    await tester.tap(find.text('العودة إلى الرئيسية'));
    await tester.pumpAndSettle();
    expect(tester.heading, 'أهلًا بك');
  });

  for (final location in [
    '/',
    '/services',
    '/services/item/oil',
    '/services/category/maintenance',
    '/store',
    '/store/product/filter',
    '/store/product/gone',
    '/store/cart',
    '/bookings',
    '/bookings/new?service=oil&car=car',
    '/bookings/view/booking',
    '/account',
    '/account/settings',
    '/account/privacy',
    '/account/profile',
    '/account/vehicles',
    '/account/vehicles/new',
    '/account/vehicles/view/car',
    '/account/vehicles/view/car/history',
    '/account/favorites',
    '/account/orders',
    '/account/orders/view/order',
    '/account/loyalty',
    '/account/notifications',
    '/account/sign-in',
    '/account/sign-up',
    '/account/reset-password',
    '/missing',
  ]) {
    testWidgets('$location fits every size, language and text size', (
      tester,
    ) async {
      server
        ..userId = 'user'
        ..bookings = [
          booking(
            startsAt: DateTime.utc(2025, 1, 1, 9),
            status: BookingStatus.completed,
          ),
        ]
        ..favorites = ['filter']
        ..reminders = [reminder(dueIn: 5)]
        ..orders = [order];
      for (final (size, language, textScale) in [
        (const Size(320, 568), 'ar', 2.0),
        (const Size(320, 568), 'en', 2.0),
        (phone, 'ar', 1.0),
        (phone, 'en', 1.0),
        (tablet, 'en', 2.0),
        (desktop, 'ar', 1.0),
      ]) {
        await tester.pumpApp(
          server,
          size: size,
          location: location,
          language: language,
          textScale: textScale,
        );
        // Everything further down must fit too.
        final page = find.byType(PageFrame);
        if (page.evaluate().isNotEmpty) {
          for (var i = 0; i < 6; i++) {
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
