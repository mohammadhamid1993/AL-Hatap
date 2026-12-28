import 'package:core/core.dart';
import 'package:customer_app/features/home/offer_slides.dart';
import 'package:customer_app/features/store/cart_screen.dart';
import 'package:customer_app/install/install_prompt.dart';
import 'package:customer_app/install/install_service.dart';
import 'package:customer_app/push/push_service.dart';
import 'package:customer_app/routes.dart';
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

  testWidgets('opening suggests notifications where nothing to install', (
    tester,
  ) async {
    final push = FakePush();
    await tester.pumpApp(server, push: push, suggestions: true);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(ActionButton).last);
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

  testWidgets('booking a service sends the chosen car and time', (
    tester,
  ) async {
    final slot = DateTime.utc(2099, 1, 1, 9);
    server
      ..userId = 'user'
      ..slots = [slot];
    await tester.pumpApp(server, location: '/bookings/new?service=oil');

    final next = find.widgetWithText(FilledButton, 'متابعة');
    await tester.click(next);
    expect(
      tester.widget<FilledButton>(next).onPressed,
      isNull,
      reason: 'no time chosen yet',
    );

    final days = find.descendant(
      of: find.byWidgetPredicate(
        (w) => w is ListView && w.scrollDirection == Axis.horizontal,
      ),
      matching: find.byType(ChoiceChip),
    );
    await tester.click(days.first);
    await tester.click(find.textContaining('12:00'));
    await tester.click(next);
    await tester.click(find.byType(ActionButton));

    expect(server.calls['book'], containsPair('vehicleId', 'car'));
    expect(server.calls['book'], containsPair('serviceIds', ['oil']));
    expect(server.calls['book'], containsPair('startsAt', slot));
    expect(server.calls['book'], containsPair('useReward', false));
    expect(tester.heading, contains('1001'));
  });

  testWidgets('booking again keeps the services and the car', (tester) async {
    server
      ..userId = 'user'
      ..vehicles = [car.copyWith(id: 'first'), car]
      ..bookings = [
        booking(
          startsAt: DateTime.utc(2025, 1, 1, 9),
          status: BookingStatus.completed,
        ),
      ]
      ..slots = [DateTime.utc(2099, 1, 1, 9)];
    await tester.pumpApp(server, location: '/bookings/view/booking');
    await tester.clickText('احجز مرة أخرى');
    await tester.clickText('متابعة');
    await tester.click(
      find
          .descendant(
            of: find.byWidgetPredicate(
              (w) => w is ListView && w.scrollDirection == Axis.horizontal,
            ),
            matching: find.byType(ChoiceChip),
          )
          .first,
    );
    await tester.click(find.textContaining('12:00'));
    await tester.clickText('متابعة');
    await tester.click(find.byType(ActionButton));
    expect(server.calls['book'], containsPair('vehicleId', 'car'));
    expect(server.calls['book'], containsPair('serviceIds', ['oil']));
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
    await tester.scrollTo(find.text('بقيت 5 أيام'));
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
    await tester.scrollTo(find.textContaining('أنشئ حسابًا وستبدأ بطاقتك'));
    expect(find.text('0 من 9'), findsOneWidget);
  });

  testWidgets('a product is saved, and put back if the server refuses', (
    tester,
  ) async {
    server.userId = 'user';
    await tester.pumpApp(server, location: '/store/product/filter');
    await tester.click(find.byTooltip('أضف إلى المفضلة'));
    expect(server.calls['favorite'], {'productId': 'filter', 'saved': true});
    server.failure = const NetworkFailure();
    await tester.click(find.byTooltip('إزالة من المفضلة'));
    expect(find.byTooltip('إزالة من المفضلة'), findsOneWidget);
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

  for (final (result, text) in [
    ((sent: true, error: null), 'أُرسل الإشعار إلى هاتفك'),
    ((sent: false, error: 'not_subscribed'), 'لا يوجد جهاز مشترك'),
    ((sent: false, error: 'http_400'), 'http_400'),
  ]) {
    testWidgets('a test notification reports back: ${result.error}', (
      tester,
    ) async {
      server
        ..userId = 'user'
        ..testPush = result;
      await tester.pumpApp(
        server,
        location: '/account/notifications',
        push: FakePush()..now = PushStatus.on,
      );
      await tester.tap(find.text('أرسل إشعارًا تجريبيًا'));
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.textContaining(text), findsOneWidget);
    });
  }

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
    await tester.click(find.byType(ActionButton));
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
    expect(find.text('الإشعارات مفعّلة على هذا الجهاز.'), findsOneWidget);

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
