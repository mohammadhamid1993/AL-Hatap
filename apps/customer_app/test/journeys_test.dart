import 'dart:typed_data';

import 'package:core/core.dart';
import 'package:customer_app/features/home/offer_slides.dart';
import 'package:customer_app/features/home/oil_card.dart';
import 'package:customer_app/features/store/cart_screen.dart';
import 'package:customer_app/install/install_prompt.dart';
import 'package:customer_app/install/install_service.dart';
import 'package:customer_app/push/push_invitation.dart';
import 'package:customer_app/push/push_service.dart';
import 'package:customer_app/routes.dart';
import 'package:customer_app/sound/sounds.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart';

import 'fakes.dart';
import 'harness.dart';

void main() {
  late FakeServer server;
  setUp(() => server = FakeServer());

  testWidgets('a guest signs in and returns to the page that asked', (
    tester,
  ) async {
    await tester.pumpApp(server, location: '/bookings');
    await tester.clickText('تسجيل الدخول');
    await tester.click(find.byType(ActionButton));
    expect(server.calls, isEmpty, reason: 'empty fields must not be sent');

    await tester.fill('رقم الهاتف', '0770 123 4567');
    await tester.fill('كلمة المرور', 'password1');
    await tester.click(find.byType(ActionButton));

    expect(server.calls['signIn']!['password'], 'password1');
    expect(tester.heading, 'حجوزاتي');
    expect(find.text('لا توجد حجوزات'), findsOneWidget);
  });

  testWidgets('home glides back to its start and loads again', (tester) async {
    await tester.pumpApp(server);
    final bar = find.byType(ShellBar);
    double offset() => tester
        .state<ScrollableState>(
          find
              .descendant(
                of: find.byType(PageFrame).last,
                matching: find.byType(Scrollable),
              )
              .first,
        )
        .position
        .pixels;
    Future<void> goDown() async {
      await tester.drag(find.byType(ListView).first, const Offset(0, -500));
      await tester.pumpAndSettle();
      expect(offset(), greaterThan(300));
    }

    final home = find.descendant(of: bar, matching: find.text('الرئيسية'));
    await goDown();
    var loads = server.serviceLoads;
    await tester.tap(home);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(offset(), greaterThan(0), reason: 'moves instead of jumping');
    await tester.pumpAndSettle();
    expect(offset(), 0);
    expect(server.serviceLoads, loads + 1);

    await goDown();
    loads = server.serviceLoads;
    await tester.tap(
      find.descendant(
        of: find.byType(PageFrame),
        matching: find.byType(BrandLogo),
      ),
    );
    await tester.pumpAndSettle();
    expect(offset(), 0);
    expect(server.serviceLoads, loads + 1);

    await goDown();
    await tester.tap(find.descendant(of: bar, matching: find.text('المتجر')));
    await tester.pumpAndSettle();
    await tester.tap(home);
    await tester.pumpAndSettle();
    expect(offset(), 0);
  });

  testWidgets('notifications that are on need no words', (tester) async {
    server
      ..userId = 'user'
      ..wantsOffers = true;
    await tester.pumpApp(
      server,
      location: '/account/notifications',
      push: FakePush()..now = PushStatus.on,
    );
    expect(find.byType(ActionButton), findsNothing);
    expect(find.textContaining('مفعّلة'), findsNothing);
  });

  testWidgets('offers are agreed to next to the notifications', (tester) async {
    server.userId = 'user';
    await tester.pumpApp(
      server,
      location: '/account/notifications',
      push: FakePush()..now = PushStatus.on,
    );
    await tester.clickText('نعم، أخبروني');
    expect(server.calls['updateProfile'], {'offers': true});
    expect(find.text('نعم، أخبروني'), findsNothing);
  });

  testWidgets('a new customer hears of offers only when asked to', (
    tester,
  ) async {
    for (final wanted in [false, true]) {
      server = FakeServer();
      await tester.pumpApp(server, location: '/account/sign-up');
      await tester.fill('الاسم الكامل', 'زيد');
      await tester.fill('رقم الهاتف', '07701234567');
      await tester.fill('كلمة المرور', 'password1');
      if (wanted) await tester.click(find.byType(Checkbox));
      await tester.click(find.byType(ActionButton));
      expect(tester.heading, 'حسابي');
      expect(server.calls['updateProfile'], wanted ? {'offers': true} : isNull);
    }
  });

  testWidgets('offers move on by themselves until paused', (tester) async {
    await tester.pumpApp(server);
    await tester.scrollTo(find.byType(OfferSlides));
    expect(find.text('خصم على فلتر الهواء لجميع السيارات'), findsOneWidget);
    expect(find.text('خصم 20٪').hitTestable(), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    expect(find.text('عرض تبديل الدهن').hitTestable(), findsOneWidget);

    await tester.tap(find.byTooltip('إيقاف الحركة'));
    await tester.pump(const Duration(seconds: 30));
    await tester.pumpAndSettle();
    expect(find.text('عرض تبديل الدهن').hitTestable(), findsOneWidget);

    await tester.tap(find.byTooltip('العرض التالي'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('العرض التالي'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('خصم على فلتر الهواء لجميع السيارات'));
    await tester.pumpAndSettle();
    expect(tester.heading, 'فلتر هواء');
  });

  testWidgets('opening suggests installing, with the browser asking', (
    tester,
  ) async {
    final install = FakeInstall(InstallWay.direct);
    await tester.pumpApp(server, install: install, suggestions: true);
    expect(find.text('لاحقاً'), findsNothing);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ActionButton, 'تثبيت'));
    await tester.pumpAndSettle();
    expect(install.asked, 1);
    expect(find.byType(InstallSheet), findsNothing);
  });

  for (final (way, step) in [
    (InstallWay.ios, 'زر المشاركة'),
    (InstallWay.android, 'قائمة المتصفح'),
    (InstallWay.inApp, 'الفتح في المتصفح'),
  ]) {
    testWidgets('explains how to install: ${way.name}', (tester) async {
      await tester.pumpApp(
        server,
        size: const Size(320, 568),
        textScale: 2,
        install: FakeInstall(way),
        suggestions: true,
      );
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expect(find.textContaining(step), findsOneWidget);
      await tester.click(find.text('فهمت'));
      expect(find.byType(InstallSheet), findsNothing);
    });
  }

  testWidgets('asks about notifications only after signing in', (tester) async {
    final push = FakePush();
    await tester.pumpApp(server, push: push, suggestions: true);
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();
    expect(find.byType(PushSheet), findsNothing, reason: 'a guest');

    server.signIn('user');
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ActionButton, 'تفعيل الإشعارات'));
    await tester.pumpAndSettle();
    expect(push.now, PushStatus.on);
    expect(find.byType(PushSheet), findsNothing);
  });

  testWidgets('turns notifications on without asking where allowed', (
    tester,
  ) async {
    server.userId = 'user';
    final push = FakePush()..allowed = true;
    await tester.pumpApp(server, push: push, suggestions: true);
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
    expect(push.now, PushStatus.on);
    expect(find.byType(PushSheet), findsNothing);
  });

  testWidgets('suggestions stay away from people who moved on', (tester) async {
    await tester.pumpApp(
      server,
      install: FakeInstall(InstallWay.ios),
      suggestions: true,
    );
    await tester.tap(find.text('حسابي').last);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.byType(InstallSheet), findsNothing);
    await tester.clickText('تثبيت التطبيق');
    expect(find.byType(InstallSheet), findsOneWidget);
  });

  test('sign-in never leads outside the app', () {
    expect(Routes.afterSignIn('/store/cart'), '/store/cart');
    for (final from in [
      null,
      '',
      'https://evil.test',
      '//evil.test',
      r'/\evil.test',
    ]) {
      expect(Routes.afterSignIn(from), Routes.account);
    }
  });

  testWidgets('a wrong password is explained', (tester) async {
    server.failure = const RejectedFailure('invalid_credentials');
    await tester.pumpApp(server, location: '/account/sign-in');
    await tester.fill('رقم الهاتف', '07701234567');
    await tester.fill('كلمة المرور', 'password1');
    await tester.click(find.byType(ActionButton));

    expect(server.userId, isNull);
    expect(find.byType(SnackBar), findsOneWidget);
    expect(tester.heading, 'تسجيل الدخول');
  });

  testWidgets('booking offers the nearest time, and any other', (tester) async {
    final slot = DateTime.utc(2099, 1, 1, 9);
    server
      ..userId = 'user'
      ..nextSlots = [slot]
      ..slots = [slot.add(const Duration(hours: 1))];
    await tester.pumpApp(server, location: '/bookings/new');
    final send = find.widgetWithText(ActionButton, 'إرسال الحجز');
    expect(tester.widget<ActionButton>(send).onPressed, isNull);

    await tester.click(find.widgetWithText(CheckboxListTile, 'تبديل الدهن'));
    expect(find.byType(CheckboxListTile), findsOneWidget);
    expect(tester.widget<ActionButton>(send).onPressed, isNotNull);

    await tester.clickText('وقت آخر');
    expect(tester.widget<ActionButton>(send).onPressed, isNull);
    await tester.click(find.widgetWithText(ChoiceChip, '1:00 م'));
    await tester.click(send);

    expect(server.calls['book'], containsPair('vehicleId', 'car'));
    expect(server.calls['book'], containsPair('serviceIds', ['oil']));
    expect(server.calls['book'], containsPair('startsAt', server.slots.single));
    expect(server.calls['book'], containsPair('useReward', false));
    expect(tester.heading, contains('1001'));
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(tester.heading, 'حجوزاتي', reason: 'not the form again');
  });

  testWidgets('the last visit is booked again in two taps', (tester) async {
    server
      ..userId = 'user'
      ..vehicles = [car.copyWith(id: 'first'), car]
      ..bookings = [
        booking(
          startsAt: DateTime.utc(2025, 1, 1, 9),
          status: BookingStatus.completed,
        ),
      ]
      ..nextSlots = [DateTime.utc(2099, 1, 1, 9)];
    await tester.pumpApp(server);
    await tester.clickText('حجز سريع');
    await tester.tap(find.widgetWithText(ActionButton, 'إرسال الحجز'));
    await tester.pumpAndSettle();
    expect(server.calls['book'], containsPair('vehicleId', 'car'));
    expect(server.calls['book'], containsPair('serviceIds', ['oil']));
    expect(
      server.calls['book'],
      containsPair('startsAt', server.nextSlots.single),
    );
  });

  testWidgets('sounds mark an order and stop when turned off', (tester) async {
    server.userId = 'user';
    final sounds = FakeSounds();
    await tester.pumpApp(
      server,
      location: '/store/product/filter',
      sounds: sounds,
    );
    await tester.click(find.byIcon(Icons.add_shopping_cart));
    expect(sounds.played, [AppSound.added]);

    await tester.pumpApp(server, location: '/account/settings', sounds: sounds);
    await tester.click(find.byType(Switch));
    await tester.clickText('المتجر');
    await tester.tap(find.text('فلتر هواء').first);
    await tester.pumpAndSettle();
    await tester.click(find.byIcon(Icons.add_shopping_cart));
    expect(sounds.played, [AppSound.added]);
  });

  testWidgets('a car added on the way is the one booked for', (tester) async {
    server
      ..userId = 'user'
      ..nextSlots = [DateTime.utc(2099, 1, 1, 9)];
    await tester.pumpApp(server, location: '/bookings/new');
    await tester.click(find.widgetWithText(CheckboxListTile, 'تبديل الدهن'));
    await tester.clickText('إضافة سيارة');
    await tester.click(find.byType(DropdownButtonFormField<String>));
    await tester.tap(find.text('غير موجود في القائمة').last);
    await tester.pumpAndSettle();
    await tester.fill('اسم الشركة', 'سايبا');
    await tester.fill('اسم الموديل', 'طيبة');
    await tester.click(find.byType(DropdownButtonFormField<int>));
    await tester.tap(find.text('${baghdadToday().year}').last);
    await tester.pumpAndSettle();
    await tester.fill('رقم اللوحة', '999');
    await tester.click(find.widgetWithText(ActionButton, 'حفظ'));
    expect(tester.heading, 'حجز جديد');
    await tester.click(find.widgetWithText(ActionButton, 'إرسال الحجز'));
    expect(server.calls['book'], containsPair('vehicleId', 'new'));
    expect(server.calls['book'], containsPair('serviceIds', ['oil']));
  });

  testWidgets('the next visit is on the home page and can be moved', (
    tester,
  ) async {
    final slot = DateTime.utc(2099, 1, 1, 9);
    server
      ..userId = 'user'
      ..bookings = [
        booking(startsAt: DateTime.now().add(const Duration(days: 3))),
      ]
      ..todayIsFull = true
      ..slots = [slot];
    await tester.pumpApp(server);
    expect(find.text('بعد 3 أيام'), findsOneWidget);
    await tester.clickText('تغيير الموعد');
    await tester.click(find.widgetWithText(ChoiceChip, '12:00 م'));
    await tester.click(find.byType(ActionButton).last);
    expect(server.calls['reschedule'], {'id': 'booking', 'startsAt': slot});
    expect(tester.heading, 'مركز الحطاب لخدمة السيارات');
  });

  testWidgets('extra work waits for the customer to agree', (tester) async {
    server
      ..userId = 'user'
      ..bookings = [
        booking(
          startsAt: DateTime.now(),
          status: BookingStatus.inProgress,
        ).copyWith(
          extras: [
            BookingExtra(
              id: 'extra',
              name: 'تبديل فلتر المكيف',
              price: 15000,
              status: ExtraStatus.waiting,
              createdAt: DateTime.utc(2026),
            ),
          ],
        ),
      ];
    await tester.pumpApp(server, location: '/bookings/view/booking');
    await tester.clickText('موافق');
    expect(server.calls['answerExtra'], {'id': 'extra', 'accept': true});
  });

  testWidgets('comments are read, written, answered and deleted', (
    tester,
  ) async {
    server.userId = 'user';
    await tester.pumpApp(server, location: '/store/product/filter');
    await tester.scrollTo(find.text('شكرًا لك'));
    expect(find.text('سارة'), findsOneWidget);
    expect(find.text('المركز'), findsOneWidget);

    await tester.scrollTo(find.byType(TextField));
    await tester.enterText(find.byType(TextField), 'ممتاز');
    await tester.pump();
    await tester.click(find.widgetWithText(ActionButton, 'إرسال'));
    expect(server.calls['comment'], {
      'productId': 'filter',
      'body': 'ممتاز',
      'parentId': null,
    });

    await tester.click(find.widgetWithText(TextButton, 'رد').last);
    await tester.enterText(find.byType(TextField).last, 'وأنا كذلك');
    await tester.pump();
    await tester.click(find.widgetWithText(ActionButton, 'إرسال').last);
    expect(server.calls['comment'], containsPair('parentId', 'first'));

    await tester.click(find.widgetWithText(TextButton, 'حذف').first);
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(FilledButton),
      ),
    );
    await tester.pumpAndSettle();
    expect(server.calls, contains('deleteComment'));
  });

  testWidgets('a guest reads comments and signs in to write', (tester) async {
    await tester.pumpApp(server, location: '/services/item/oil');
    await tester.clickText('سجّل الدخول لتعلّق');
    expect(tester.heading, 'تسجيل الدخول');
    await tester.fill('رقم الهاتف', '07701234567');
    await tester.fill('كلمة المرور', 'password1');
    await tester.click(find.byType(ActionButton));
    expect(tester.heading, 'تبديل الدهن');
    expect(find.byType(BackButton), findsOneWidget);
  });

  testWidgets('search finds services and products together', (tester) async {
    await tester.pumpApp(server);
    await tester.tap(find.byTooltip('ابحث عن خدمة أو منتج'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'فلتر');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('فلتر هواء'), findsOneWidget);
    expect(find.text('تبديل الدهن'), findsNothing);
    await tester.enterText(find.byType(TextField), 'تبديل');
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('تبديل الدهن'), findsOneWidget);
  });

  testWidgets("the centre's link opens a ready account", (tester) async {
    server.invitation = (
      name: 'حسين',
      phone: '+9647709998887',
      hasAccount: false,
    );
    await tester.pumpApp(server, location: '/account/invite/GOOD');
    expect(find.text('07709998887'), findsOneWidget);
    await tester.fill('كلمة المرور', 'password1');
    await tester.click(find.widgetWithText(ActionButton, 'فتح حسابي'));
    expect(server.calls['signUp'], {'name': 'حسين', 'phone': '+9647709998887'});
    expect(server.calls['redeem'], {'code': 'GOOD'});
    expect(tester.heading, 'حسابي');
  });

  testWidgets('a used link says so', (tester) async {
    await tester.pumpApp(server, location: '/account/invite/OLD');
    expect(find.textContaining('استُخدم من قبل'), findsOneWidget);
  });

  testWidgets("a friend's link fills in the code", (tester) async {
    await tester.pumpApp(server, location: '/account/sign-up?friend=ALI123');
    await tester.fill('الاسم الكامل', 'زيد');
    await tester.fill('رقم الهاتف', '07701234567');
    await tester.fill('كلمة المرور', 'password1');
    await tester.click(find.byType(ActionButton));
    expect(server.calls['referral'], {'code': 'ALI123'});
    expect(tester.heading, 'حسابي');
  });

  testWidgets('the loyalty page shows level, coupons and the friend code', (
    tester,
  ) async {
    server.userId = 'user';
    await tester.pumpApp(server, location: '/account/loyalty');
    await tester.scrollTo(find.text('بقيت 3 زيارات إلى المستوى الذهبي'));
    await tester.scrollTo(find.textContaining('FRIEND1'));
    await tester.scrollTo(find.text('ALI123'));
  });

  testWidgets('the picture is chosen and removed', (tester) async {
    server.userId = 'user';
    final device = FakeDevice()
      ..photo = Photo(Uint8List.fromList([1]), 'image/png');
    await tester.pumpApp(server, location: '/account/profile', device: device);
    await tester.clickText('اختيار صورة شخصية');
    expect(server.calls['avatar'], {'photo': device.photo, 'previous': null});
  });

  testWidgets('a finished booking is reviewed once', (tester) async {
    server
      ..userId = 'user'
      ..bookings = [
        booking(
          startsAt: DateTime.utc(2025, 1, 1, 9),
          status: BookingStatus.completed,
        ),
      ];
    await tester.pumpApp(server, location: '/bookings/view/booking');
    expect(find.text('إرسال التقييم'), findsNothing);
    await tester.click(find.byTooltip('4 من 5'));
    await tester.clickText('إرسال التقييم');
    expect(server.calls['review'], {'rating': 4, 'bookingId': 'booking'});
    expect(find.text('تقييمك'), findsOneWidget);
    expect(find.text('إرسال التقييم'), findsNothing);
  });

  testWidgets('the oil reminder shows on the home page and can be moved', (
    tester,
  ) async {
    server
      ..userId = 'user'
      ..reminders = [reminder(dueIn: 5)];
    await tester.pumpApp(server);
    await tester.scrollTo(find.byType(OilCard));
    expect(find.text('بقيت 5 أيام'), findsWidgets);
    final bar = tester.widget<LinearProgressIndicator>(
      find.byType(LinearProgressIndicator),
    );
    expect(bar.value, closeTo(85 / 90, 0.001));

    await tester.clickText('تغيير الموعد');
    await tester.tap(find.byType(Switch));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ActionButton, 'حفظ'));
    await tester.pumpAndSettle();
    expect(
      server.calls['setOilReminder'],
      allOf(
        containsPair('isEnabled', false),
        containsPair('dueOn', server.reminders.single.dueOn),
      ),
    );
  });

  testWidgets('a service lists what it includes', (tester) async {
    await tester.pumpApp(server, location: '/services/item/oil');
    expect(find.text('السعر بحسب نوع الدهن.'), findsOneWidget);
    expect(find.text('تشمل الخدمة'), findsOneWidget);
    expect(find.text('تبديل الفلتر'), findsOneWidget);
  });

  testWidgets('guests learn what the loyalty card is for', (tester) async {
    await tester.pumpApp(server);
    await tester.scrollTo(find.textContaining('كل 9 عمليات'));
    expect(find.text('0 من 9'), findsOneWidget);
  });

  testWidgets('a product is saved, and put back if the server refuses', (
    tester,
  ) async {
    server.userId = 'user';
    await tester.pumpApp(server, location: '/store/product/filter');
    await tester.click(find.byTooltip('أعجبني'));
    expect(server.calls['favorite'], {'productId': 'filter', 'saved': true});
    server.failure = const NetworkFailure();
    await tester.click(find.byTooltip('إلغاء الإعجاب'));
    expect(find.byTooltip('إلغاء الإعجاب'), findsOneWidget);
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('changes made elsewhere appear by themselves', (tester) async {
    server
      ..userId = 'user'
      ..orders = [order];
    await tester.pumpApp(server, location: '/account/orders/view/order');
    expect(find.text('قيد التجهيز'), findsNothing);
    server
      ..orders = [order.copyWith(status: OrderStatus.preparing)]
      ..changes.add('orders');
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('قيد التجهيز'), findsWidgets);
  });

  testWidgets('says so when notifications could not start', (tester) async {
    server.userId = 'user';
    await tester.pumpApp(
      server,
      location: '/account/notifications',
      push: FakePush()..now = PushStatus.failed,
    );
    expect(find.textContaining('تعذّر تشغيل الإشعارات'), findsOneWidget);
  });

  testWidgets('a booking about to start cannot be cancelled', (tester) async {
    final push = FakePush()..now = PushStatus.on;
    server
      ..userId = 'user'
      ..bookings = [
        booking(startsAt: DateTime.now().add(const Duration(hours: 1))),
      ];
    await tester.pumpApp(
      server,
      location: '/bookings/view/booking',
      push: push,
    );
    await tester.drag(find.byType(ListView).last, const Offset(0, -2000));
    await tester.pumpAndSettle();
    expect(find.byType(ActionButton), findsNothing);

    server.bookings = [
      booking(startsAt: DateTime.now().add(const Duration(hours: 5))),
    ];
    await tester.pumpApp(
      server,
      location: '/bookings/view/booking',
      push: push,
    );
    await tester.scrollTo(find.byType(ActionButton));
    await tester.tap(find.byType(ActionButton));
    // The button keeps spinning while the question is open.
    await tester.pump(const Duration(seconds: 1));
    expect(server.calls, isEmpty, reason: 'asks first');
    await tester.tap(
      find.descendant(
        of: find.byType(AlertDialog),
        matching: find.byType(FilledButton),
      ),
    );
    await tester.pumpAndSettle();
    expect(server.calls, contains('cancelBooking'));
  });

  testWidgets('an order goes from product to confirmation', (tester) async {
    server.userId = 'user';
    await tester.pumpApp(server, location: '/store/product/filter');
    await tester.click(find.byIcon(Icons.add));
    await tester.click(find.byIcon(Icons.add_shopping_cart));
    await tester.tap(find.byType(SnackBarAction));
    await tester.pumpAndSettle();
    expect(find.textContaining('24,000'), findsWidgets);
    await tester.click(find.widgetWithText(FilledButton, 'إتمام الطلب'));

    await tester.fill('كوبون الخصم', 'WRONG');
    await tester.click(find.widgetWithText(ActionButton, 'تطبيق'));
    expect(find.byType(InputChip), findsNothing);
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    await tester.fill('كوبون الخصم', 'OIL10');
    await tester.click(find.widgetWithText(ActionButton, 'تطبيق'));
    expect(find.byType(InputChip), findsOneWidget);

    server.failure = const NetworkFailure();
    await tester.click(find.byType(ActionButton));
    final first = server.calls['order']!['requestId'];
    expect(find.byType(SnackBar), findsOneWidget);

    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    await tester.click(find.byType(ActionButton));
    expect(server.calls['order'], containsPair('expectedTotal', 23000));
    expect(server.calls['order'], containsPair('coupon', 'OIL10'));
    expect(
      server.calls['order'],
      containsPair('requestId', first),
      reason: 'a retry must not create a second order',
    );
    expect(tester.heading, contains('5001'));

    await tester.click(find.byIcon(Icons.storefront_outlined));
    await tester.click(find.byTooltip('السلة'));
    expect(find.byType(EmptyCart), findsOneWidget);
  });

  testWidgets('delivery needs a place chosen on the map', (tester) async {
    server.userId = 'user';
    final device = FakeDevice()..location = const GeoPoint(33.31, 44.42);
    await tester.pumpApp(
      server,
      location: '/store/product/filter',
      device: device,
    );
    await tester.click(find.byIcon(Icons.add_shopping_cart));
    await tester.tap(find.byType(SnackBarAction));
    await tester.pumpAndSettle();
    await tester.click(find.widgetWithText(FilledButton, 'إتمام الطلب'));
    await tester.clickText('توصيل');
    await tester.click(find.byType(DropdownButtonFormField<String>));
    await tester.tap(find.text('بغداد').last);
    await tester.pumpAndSettle();

    await tester.click(find.widgetWithText(ActionButton, 'إرسال الطلب'));
    expect(server.calls, isEmpty, reason: 'no place chosen yet');

    await tester.click(find.byIcon(Icons.map_outlined));
    expect(find.byType(FlutterMap), findsOneWidget);
    final use = find.descendant(
      of: find.byType(Dialog),
      matching: find.byType(FilledButton),
    );
    expect(tester.widget<FilledButton>(use).onPressed, isNull);
    await tester.tap(find.byIcon(Icons.my_location));
    await tester.pumpAndSettle();
    await tester.tap(use);
    await tester.pumpAndSettle();
    await tester.click(find.widgetWithText(ActionButton, 'إرسال الطلب'));

    final address = server.calls['order']!['address']! as DeliveryAddress;
    expect(address.latitude, closeTo(33.31, 1e-6));
    expect(address.governorateId, 'baghdad');
    expect(server.calls['order'], containsPair('expectedTotal', 17000));
  });

  testWidgets('a product no longer sold must leave the cart first', (
    tester,
  ) async {
    server.userId = 'user';
    await tester.pumpApp(server, location: '/store/product/filter');
    await tester.click(find.byIcon(Icons.add_shopping_cart));
    server.products = [wiper];
    await tester.tap(find.byType(SnackBarAction));
    await tester.pumpAndSettle();

    FilledButton checkout() => tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'إتمام الطلب'),
    );
    expect(checkout().onPressed, isNull);
    await tester.click(find.byIcon(Icons.delete_outline));
    expect(find.widgetWithText(FilledButton, 'إتمام الطلب'), findsNothing);
  });

  testWidgets('a car missing from the list is typed by hand', (tester) async {
    server.userId = 'user';
    await tester.pumpApp(server, location: '/account/vehicles/new');
    await tester.click(find.byType(DropdownButtonFormField<String>));
    await tester.tap(find.text('غير موجود في القائمة').last);
    await tester.pumpAndSettle();
    await tester.fill('اسم الشركة', 'سايبا');
    await tester.fill('اسم الموديل', 'طيبة');
    await tester.click(find.byType(DropdownButtonFormField<int>));
    await tester.tap(find.text('${baghdadToday().year}').last);
    await tester.pumpAndSettle();
    await tester.fill('رقم اللوحة', '999');
    await tester.click(find.widgetWithText(ActionButton, 'حفظ'));

    expect(server.calls['addVehicle'], containsPair('other_make', 'سايبا'));
    expect(server.calls['addVehicle'], containsPair('make_id', null));
    expect(tester.heading, 'سياراتي');
    expect(find.textContaining('سايبا طيبة'), findsOneWidget);
  });

  testWidgets('an invitation code links earlier visits', (tester) async {
    server.userId = 'user';
    await tester.pumpApp(server, location: '/account/loyalty');
    final code = find.byType(TextFormField);
    await tester.scrollTo(code);
    await tester.enterText(code, 'BAD');
    await tester.click(find.widgetWithText(ActionButton, 'ربط'));
    expect(find.text('الرمز غير صحيح أو انتهت صلاحيته.'), findsOneWidget);
  });

  testWidgets('signing out hides personal pages', (tester) async {
    server.userId = 'user';
    await tester.pumpApp(server, location: '/account');
    expect(find.text('علي حسن'), findsOneWidget);
    await tester.clickText('تسجيل الخروج');
    expect(find.text('علي حسن'), findsNothing);
    expect(find.text('إنشاء حساب'), findsOneWidget);
  });

  testWidgets('an unread notification opens what it is about', (tester) async {
    server
      ..userId = 'user'
      ..orders = [order];
    await tester.pumpApp(server, location: '/account/notifications');
    expect(server.calls, contains('markRead'), reason: 'opening reads them');
    await tester.clickText('طلبك جاهز');
    expect(tester.heading, contains('5001'));
  });

  testWidgets('push follows the account and leads to the right page', (
    tester,
  ) async {
    final push = FakePush();
    server
      ..userId = 'user'
      ..orders = [order];
    await tester.pumpApp(
      server,
      location: '/account/notifications',
      push: push,
    );
    expect(push.accounts, ['user']);
    expect(push.language, 'ar');

    await tester.clickText('تفعيل الإشعارات');
    expect(push.now, PushStatus.on);

    push.tap('order', 'order');
    await tester.pumpAndSettle();
    expect(tester.heading, contains('5001'));
    push.tap('something new', null);
    await tester.pumpAndSettle();
    expect(tester.heading, contains('5001'));

    server.signIn(null);
    await tester.pumpAndSettle();
    expect(push.accounts, ['user', null]);
  });
}
