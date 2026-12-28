import 'dart:io';

import 'package:customer_app/version.dart';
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
    expect(tester.heading, 'مركز الحطاب لخدمة السيارات');

    final bar = find.byType(ShellBar);
    for (final tab in tabs.where((tab) => tab != 'حجوزاتي')) {
      await tester.tap(find.descendant(of: bar, matching: find.text(tab)));
      await tester.pumpAndSettle();
      expect(tester.heading, tab);
    }

    await tester.tap(find.descendant(of: bar, matching: find.text('احجز')));
    await tester.pumpAndSettle();
    expect(tester.heading, 'حجز جديد');
    // The part that stands out over the page works too.
    await tester.clickText('الرئيسية');
    await tester.tapAt(tester.getTopLeft(bar) + const Offset(180, 12));
    await tester.pumpAndSettle();
    expect(tester.heading, 'حجز جديد');
  });

  testWidgets('side navigation opens every tab on wide windows', (
    tester,
  ) async {
    await tester.pumpApp(server, size: desktop);
    expect(find.byType(ShellBar), findsNothing);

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
    expect(tester.heading, 'مركز الحطاب لخدمة السيارات');
  });

  testWidgets('back returns to where one came from, in any tab', (
    tester,
  ) async {
    server.userId = 'user';
    Future<void> phoneBack() async {
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
    }

    const home = 'مركز الحطاب لخدمة السيارات';
    await tester.pumpApp(server);
    await tester.click(find.byTooltip('الإشعارات: 1 غير مقروء'));
    expect(tester.heading, 'الإشعارات');
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(tester.heading, home);

    // From the account to a tab, and on to a page below it.
    await tester.clickText('حسابي');
    expect(find.byType(BackButton), findsNothing);
    await tester.click(find.widgetWithText(ListTile, 'حجوزاتي'));
    expect(tester.heading, 'حجوزاتي');
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(tester.heading, 'حسابي');
    await tester.click(find.widgetWithText(ListTile, 'المفضلة'));
    await phoneBack();
    expect(tester.heading, 'حسابي');
    await phoneBack();
    expect(tester.heading, home);
  });

  testWidgets('back from a link goes up once and stays there', (tester) async {
    await tester.pumpApp(server, location: '/services/item/oil');
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(tester.heading, 'الخدمات');
    expect(find.byType(BackButton), findsNothing);
  });

  test('the version shown is the one built', () {
    expect(
      File('pubspec.yaml').readAsStringSync(),
      contains('version: $appVersion+'),
    );
  });

  for (final location in [
    '/',
    '/search',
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
    '/bookings/view/booking/time',
    '/bookings/view/coming',
    '/bookings/view/coming/time',
    '/account',
    '/account/settings',
    '/account/about',
    '/account/invite/CODE',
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
          booking(startsAt: DateTime.now().add(const Duration(hours: 5)))
              .copyWith(
                id: 'coming',
                extras: [
                  BookingExtra(
                    id: 'extra',
                    name: 'تبديل فلتر المكيف',
                    note: 'الفلتر الحالي مسدود.',
                    price: 15000,
                    status: ExtraStatus.waiting,
                    createdAt: DateTime.utc(2026),
                  ),
                ],
              ),
        ]
        ..slots = [DateTime.utc(2099, 1, 1, 9)]
        ..nextSlots = [DateTime.utc(2099, 1, 1, 9)]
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
