import 'dart:convert';

import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:repositories/repositories.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart';

import 'fakes.dart';
import 'harness.dart';

void main() {
  late FakeServer server;
  late FakeDevice device;
  setUp(() {
    server = FakeServer();
    device = FakeDevice();
  });

  Finder inDialog(String text) =>
      find.descendant(of: find.byType(AlertDialog), matching: find.text(text));

  group('access', () {
    testWidgets('nothing shows before signing in with a code', (tester) async {
      server
        ..userId = null
        ..access = AdminAccess.needsCode;
      await tester.pumpApp(server, location: '/customers');
      expect(find.text('علي حسن'), findsNothing);

      await tester.fill('رقم الهاتف', '07701234567');
      await tester.fill('كلمة المرور', 'long password');
      await tester.clickText('تسجيل الدخول');
      expect(server.calls['signIn'], ['07701234567', 'long password']);
      expect(find.text('علي حسن'), findsNothing);

      await tester.fill('رمز المصادقة', '123456');
      await tester.clickText('تأكيد');
      expect(server.calls['verify'], ['123456', null]);
      expect(find.text('علي حسن'), findsOneWidget);
    });

    testWidgets('a customer is told this is not their app', (tester) async {
      server.access = AdminAccess.denied;
      await tester.pumpApp(server);
      expect(find.text('هذا الحساب ليس حساب إدارة'), findsOneWidget);
      await tester.clickText('تسجيل الخروج');
      expect(find.text('رقم الهاتف'), findsOneWidget);
    });

    testWidgets('the first sign-in links an authenticator', (tester) async {
      server.access = AdminAccess.needsEnrolment;
      await tester.pumpApp(server);
      await tester.clickText('بدء الإعداد');
      expect(find.text('ABCDEF'), findsOneWidget);
      await tester.fill('رمز المصادقة', '123456');
      await tester.clickText('تأكيد');
      expect(server.calls['verify'], ['123456', 'factor']);
      expect(tester.heading, 'لوحة المتابعة');
    });
  });

  group('bookings', () {
    testWidgets('confirms, then starts', (tester) async {
      await tester.pumpApp(server, location: '/bookings');
      // Right from the day's list.
      await tester.clickText('قبول');
      expect(server.calls['setBookingStatus'], [BookingStatus.confirmed, null]);
      await tester.clickText('بدء العمل');
      expect(server.calls['setBookingStatus']!.first, BookingStatus.inProgress);
    });

    testWidgets('cancelling needs a reason', (tester) async {
      server.booking = bookingWith(BookingStatus.confirmed);
      await tester.pumpApp(server, location: '/bookings/view/booking');
      await tester.clickText('إلغاء الحجز');
      await tester.tap(inDialog('إلغاء الحجز').last);
      await tester.settle();
      expect(server.calls, isEmpty);

      await tester.fill('السبب', 'المركز مغلق');
      await tester.tap(inDialog('إلغاء الحجز').last);
      await tester.settle();
      expect(server.calls['setBookingStatus'], [
        BookingStatus.cancelled,
        'المركز مغلق',
      ]);
    });

    testWidgets('completing asks about a reward nobody mentioned', (
      tester,
    ) async {
      server.booking = bookingWith(BookingStatus.inProgress);
      await tester.pumpApp(server, location: '/bookings/view/booking');
      await tester.clickText('إنهاء الحجز');
      await tester.fill('فحص عام', '15000');
      server.failure = const RejectedFailure('reward_available');
      await tester.tap(inDialog('إنهاء الحجز').last);
      await tester.settle();
      final first = server.calls['completeBooking']!;

      await tester.tap(find.text('استخدام التبديل المجاني').last);
      await tester.settle();
      final second = server.calls['completeBooking']!;
      expect(second, contains(equals({'line': 0, 'line2': 15000})));
      expect(first, contains(equals({'line': 25000, 'line2': 15000})));
      expect(find.byType(AlertDialog), findsNothing);
    });

    testWidgets('rejects with a ready reason', (tester) async {
      await tester.pumpApp(server);
      await tester.click(find.widgetWithText(OutlinedButton, 'رفض').first);
      await tester.tap(inDialog('الموعد ممتلئ'));
      await tester.tap(inDialog('رفض').last);
      await tester.settle();
      expect(server.calls['setBookingStatus'], [
        BookingStatus.cancelled,
        'الموعد ممتلئ',
      ]);
    });

    testWidgets('moves a booking to a free time', (tester) async {
      await tester.pumpApp(server, location: '/bookings/view/booking');
      await tester.clickText('تغيير الموعد');
      await tester.tap(inDialog('حفظ'));
      await tester.settle();
      expect(server.calls, isEmpty, reason: 'no time chosen');
      await tester.tap(inDialog('2:00 م'));
      await tester.settle();
      await tester.tap(inDialog('حفظ'));
      await tester.settle();
      expect(server.calls['reschedule']!.first, 'booking');
      expect(find.byType(AlertDialog), findsNothing);
    });

    testWidgets('asks the customer about extra work', (tester) async {
      server.booking = bookingWith(BookingStatus.inProgress);
      await tester.pumpApp(server, location: '/bookings/view/booking');
      expect(find.text('بانتظار رد الزبون'), findsOneWidget);
      await tester.clickText('سحب');
      expect(server.calls['withdrawExtra'], ['extra']);
      await tester.clickText('عمل إضافي بموافقة الزبون');
      await tester.fill('العمل المطلوب', 'تبديل بطارية');
      await tester.fill('السعر (د.ع)', '90000');
      await tester.tap(inDialog('إرسال للزبون'));
      await tester.settle();
      expect(
        server.calls['proposeExtra'],
        containsAll(<Object>['booking', 'تبديل بطارية', 90000]),
      );
    });

    testWidgets('the month leads to the day', (tester) async {
      await tester.pumpApp(server, location: '/bookings');
      await tester.clickText('شهر');
      await tester.clickText('1');
      expect(
        find.text('علي حسن').evaluate().length +
            find.text('لا حجوزات في هذه الفترة.').evaluate().length,
        1,
      );
    });
  });

  group('orders', () {
    testWidgets('confirms and hands over', (tester) async {
      await tester.pumpApp(server, location: '/orders');
      await tester.clickText('علي حسن');
      await tester.clickText('قبول الطلب');
      await tester.clickText('خرج للتوصيل');
      await tester.clickText('تم التسليم');
      expect(server.order.status, OrderStatus.completed);
    });

    testWidgets('names what is missing from stock', (tester) async {
      server.failure = const RejectedFailure(
        'insufficient_stock',
        detail: [
          {
            'product_id': 'filter',
            'name_ar': 'فلتر',
            'needed': 2,
            'available': 1,
          },
        ],
      );
      await tester.pumpApp(server, location: '/orders/view/order');
      await tester.clickText('قبول الطلب');
      expect(find.text('المطلوب 2، المتوفر 1'), findsOneWidget);
      expect(server.order.status, OrderStatus.pendingConfirmation);
    });

    testWidgets('changes the delivery fee', (tester) async {
      await tester.pumpApp(server, location: '/orders/view/order');
      await tester.clickText('تعديل أجرة التوصيل');
      await tester.enterText(
        find.descendant(
          of: find.byType(AlertDialog),
          matching: find.byType(TextFormField),
        ),
        '٧٠٠٠',
      );
      await tester.tap(inDialog('حفظ'));
      await tester.settle();
      expect(server.calls['setDeliveryFee'], ['order', 7000]);
    });

    testWidgets('writes to the customer on WhatsApp', (tester) async {
      await tester.pumpApp(
        server,
        location: '/orders/view/order',
        device: device,
      );
      await tester.clickText('إرسال عبر واتساب');
      expect(device.opened.single.path, contains('9647701234567'));
      expect(device.opened.single.queryParameters['text'], contains('5001'));
    });

    testWidgets('shares the invoice as a PDF', (tester) async {
      await tester.pumpApp(
        server,
        location: '/orders/view/order/invoice',
        device: device,
      );
      // Drawing to a picture happens outside the test's clock.
      await tester.runAsync(() async {
        await tester.tap(find.text('مشاركة الفاتورة'));
        for (var i = 0; i < 100 && device.shared.isEmpty; i++) {
          await Future<void>.delayed(const Duration(milliseconds: 50));
        }
      });
      await tester.settle();
      final pdf = device.shared['invoice-5001.pdf']!;
      expect(ascii.decode(pdf.sublist(0, 4)), '%PDF');
    });
  });

  group('catalogue', () {
    testWidgets('adds a product with its first stock', (tester) async {
      await tester.pumpApp(server, location: '/products/new');
      await tester.clickText('حفظ');
      expect(server.calls, isEmpty);

      await tester.fill('الاسم بالعربية', 'بطارية');
      await tester.fill('السعر (د.ع)', '90000');
      await tester.fill('السعر قبل التخفيض (د.ع)', '100000');
      await tester.fill('الكمية الحالية في المخزن', '4');
      await tester.click(find.byType(DropdownButtonFormField<String>));
      await tester.tap(find.text('فلاتر').last);
      await tester.settle();
      await tester.clickText('حفظ');

      final product = server.calls['saveProduct']!.first! as Product;
      expect(product.price, 90000);
      expect(product.oldPrice, 100000);
      expect(product.categoryId, 'filters');
      final stock = server.calls['changeStock']!.single! as PendingStockChange;
      expect((stock.productId, stock.delta), (product.id, 4));
      expect(tester.heading, 'المنتجات');
    });

    testWidgets('keeps the other details when a service changes', (
      tester,
    ) async {
      await tester.pumpApp(server, location: '/services/view/oil');
      await tester.fill('السعر (د.ع)', '30000');
      await tester.clickText('حفظ');
      expect(server.calls['saveService'], [
        oilChange.copyWith(price: 30000, descriptionAr: ''),
        false,
      ]);
    });

    testWidgets('a used service explains why it stays', (tester) async {
      server.failure = const RejectedFailure('in_use');
      await tester.pumpApp(server, location: '/services/view/oil');
      await tester.clickText('حذف');
      await tester.tap(inDialog('حذف'));
      await tester.settle();
      expect(find.byType(SnackBar), findsOneWidget);
      expect(tester.heading, 'تعديل الخدمة');
    });
  });

  testWidgets('stock changed offline waits, then is sent', (tester) async {
    server.offline = true;
    await tester.pumpApp(server, location: '/inventory/view/filter');
    await tester.clickText('خصم كمية');
    await tester.fill('الكمية', '2');
    await tester.fill('السبب', 'تالف');
    await tester.tap(inDialog('حفظ'));
    await tester.settle();
    expect(server.pending.single.delta, -2);

    await tester.click(find.byType(BackButton));
    expect(find.text('بانتظار الاتصال'), findsOneWidget);
    server.offline = false;
    await tester.clickText('إرسال الآن');
    expect(server.calls['sendPending'], hasLength(1));
    expect(find.text('بانتظار الاتصال'), findsNothing);
  });

  testWidgets('changes left from an earlier run go out by themselves', (
    tester,
  ) async {
    server.pending = const [
      PendingStockChange(
        requestId: 'r',
        productId: 'filter',
        productName: 'فلتر',
        delta: 1,
        reason: StockReason.restock,
      ),
    ];
    await tester.pumpApp(server);
    expect(server.calls['sendPending'], hasLength(1));
  });

  group('customers', () {
    testWidgets('records an oil change', (tester) async {
      await tester.pumpApp(server, location: '/customers/view/walkin');
      await tester.clickText('تسجيل زيارة');
      await tester.tap(find.byType(DropdownButtonFormField<CarService>));
      await tester.settle();
      expect(find.text('فحص عام'), findsNothing, reason: 'hidden service');
      await tester.tap(find.text('تبديل الدهن').last);
      await tester.settle();
      await tester.tap(inDialog('حفظ'));
      await tester.settle();
      expect(
        server.calls['recordVisit'],
        containsAll(<Object>['walkin', 'oil', 25000]),
      );
    });

    testWidgets('does not take over an account by accident', (tester) async {
      server.failure = const RejectedFailure(
        'account_exists',
        detail: {'profile_id': 'ali'},
      );
      await tester.pumpApp(server, location: '/customers');
      await tester.clickText('إنشاء حساب لزبون');
      await tester.fill('الاسم الكامل', 'سعد');
      await tester.fill('رقم الهاتف', '07701234567');
      await tester.clickText('إضافة سيارته');
      await tester.clickText('إنشاء الحساب وإرسال الرابط');
      await tester.tap(find.text('إنشاء سجل منفصل'));
      await tester.settle();
      expect(server.calls['createCustomer']!.last, isTrue);
      expect(server.calls, isNot(contains('addVehicle')));
      await tester.tap(inDialog('إغلاق'));
      await tester.settle();
      expect(tester.heading, 'سعد كريم');
    });

    testWidgets('makes an account with its car and service', (tester) async {
      await tester.pumpApp(server, location: '/customers/new', device: device);
      await tester.fill('الاسم الكامل', 'سعد');
      await tester.fill('رقم الهاتف', '07709999999');
      Future<void> choose(Finder field, String text) async {
        await tester.click(field);
        await tester.tap(find.text(text).last);
        await tester.settle();
      }

      final lists = find.byType(DropdownButtonFormField<String>);
      await choose(lists.first, 'تويوتا');
      await choose(lists.last, 'كورولا');
      await choose(
        find.byType(DropdownButtonFormField<int>),
        '${baghdadToday().year}',
      );
      await tester.fill('رقم اللوحة', '999');
      await tester.clickText('تسجيل خدمة تمت له');
      await choose(lists.last, 'تبديل الدهن');

      await tester.clickText('إنشاء الحساب وإرسال الرابط');
      expect(
        (server.calls['addVehicle']!.last! as VehicleDraft).modelId,
        'corolla',
      );
      expect(
        server.calls['recordVisit'],
        containsAll(<Object>['walkin', 'oil', 25000, 'car']),
      );
      await tester.tap(inDialog('إرسال عبر واتساب'));
      await tester.settle();
      final link = device.opened.single;
      expect(link.toString(), contains('9647'));
      expect(
        link.queryParameters['text'],
        allOf(contains('سعد'), contains('/account/invite/INVITE12')),
      );
      await tester.tap(inDialog('إغلاق'));
      await tester.settle();
      expect(tester.heading, 'سعد كريم');
    });

    testWidgets('sends the invitation only to its owner', (tester) async {
      await tester.pumpApp(
        server,
        location: '/customers/view/walkin',
        device: device,
      );
      await tester.clickText('إرسال رابط الحساب');
      expect(find.textContaining('INVITE12'), findsOneWidget);
      await tester.tap(inDialog('إرسال عبر واتساب'));
      await tester.settle();
      expect(
        device.opened.single.queryParameters['text'],
        contains('INVITE12'),
      );
    });

    testWidgets('issues a password code', (tester) async {
      await tester.pumpApp(server, location: '/customers/password-requests');
      await tester.clickText('إصدار رمز');
      expect(find.text('RESET123'), findsOneWidget);
    });
  });

  testWidgets('sends a notification again', (tester) async {
    await tester.pumpApp(server, location: '/settings/notifications');
    expect(find.text('لم يصل'), findsOneWidget);
    await tester.clickText('إعادة الإرسال');
    expect(server.calls['resendNotification'], ['sent']);
  });

  testWidgets('an offer that is over cannot be sent', (tester) async {
    await tester.pumpApp(server, location: '/offers/view/offer');
    await tester.clickText('إرسال إشعار للزبائن');
    expect(find.text('خصم الشتاء'), findsWidgets);
    await tester.click(
      find.widgetWithText(DropdownButtonFormField<String>, 'العرض'),
    );
    expect(find.text('خصم الشتاء · لا يظهر الآن'), findsWidgets);
  });

  testWidgets('exports the report', (tester) async {
    await tester.pumpApp(server, location: '/reports', device: device);
    await tester.clickText('تصدير CSV');
    final csv = utf8.decode(device.shared.values.single);
    expect(csv, contains('54000'));
    expect(csv, contains('فلتر هواء'));
  });

  testWidgets('centre details reject a wrong location', (tester) async {
    await tester.pumpApp(server, location: '/settings/centre');
    await tester.fill('موقع المركز', 'بغداد');
    await tester.clickText('حفظ');
    expect(server.calls, isEmpty);
    await tester.fill('موقع المركز', '33.31, 44.36');
    await tester.clickText('حفظ');
    final saved = server.calls['updateCentre']!.single! as CentreInfo;
    expect((saved.latitude, saved.longitude), (33.31, 44.36));
    expect(saved.whatsappPhone, '+9647800000000');
    expect((saved.aboutAr, saved.referralAmount), ('مركز في بغداد', 5000));
  });

  testWidgets('the bell loses its number once opened', (tester) async {
    await tester.pumpApp(server);
    await tester.click(find.byTooltip('الإشعارات: 1 غير مقروء'));
    expect(tester.heading, 'الإشعارات');
    expect(server.calls['markAlertsRead'], ['admin']);
    await tester.tap(find.byType(BackButton));
    await tester.settle();
    expect(find.byTooltip('الإشعارات'), findsOneWidget);
  });

  testWidgets('what happens is announced on any page', (tester) async {
    await tester.pumpApp(server, location: '/reports');
    expect(find.byType(SnackBar), findsNothing);
    server
      ..alerts = [alert('second'), ...server.alerts]
      ..changes.add('notifications');
    await tester.pump(const Duration(seconds: 1));
    await tester.settle();
    expect(find.textContaining('علي حسن · second'), findsOneWidget);
    await tester.tap(find.text('فتح'));
    await tester.settle();
    expect(tester.heading, 'حجز رقم 1001');
  });

  testWidgets('comments are answered, deleted and closed', (tester) async {
    await tester.pumpApp(server, location: '/comments');
    await tester.clickText('رد');
    await tester.fill('ردك باسم المركز', 'نعم يناسبها');
    await tester.tap(inDialog('إرسال'));
    await tester.settle();
    expect(server.calls['comment'], ['filter', 'نعم يناسبها', 'first']);

    await tester.clickText('إغلاق تعليقاته');
    expect(server.calls['setOpen'], [false, 'filter']);
    await tester.click(find.byType(Switch));
    expect(server.calls['setOpen'], [false, null]);
    expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);

    await tester.clickText('حذف');
    await tester.tap(inDialog('حذف'));
    await tester.settle();
    expect(server.calls['delete'], ['first']);
  });

  testWidgets('a greeting goes to everyone once confirmed', (tester) async {
    await tester.pumpApp(server, location: '/messages');
    await tester.clickText('إرسال إشعار');
    await tester.clickText('جمعة مباركة');
    await tester.fill('النص', 'نفتح من الثالثة عصرًا.');
    await tester.clickText('إرسال');
    expect(server.calls, isEmpty);
    expect(find.textContaining('يصل إلى 12 زبونًا.'), findsWidgets);
    await tester.tap(inDialog('إرسال'));
    await tester.settle();
    expect(server.calls['sendBroadcast'], [
      BroadcastKind.greeting,
      'جمعة مباركة',
      'نفتح من الثالثة عصرًا.',
      const Audience(to: AudienceGroup.all),
      null,
    ]);
    expect(tester.heading, 'إشعارات الزبائن');
  });

  testWidgets('a product is told to owners of one make', (tester) async {
    await tester.pumpApp(server, location: '/products/view/filter');
    await tester.clickText('إرسال إشعار للزبائن');
    // Begun with the product's own name and price.
    expect(find.textContaining('12,000'), findsOneWidget);
    await tester.clickText('أصحاب نوع سيارة');
    expect(find.text('يصل إلى 8 زبائن.'), findsNothing);
    await tester.clickText('إرسال');
    expect(server.calls, isEmpty, reason: 'no make chosen');
    await tester.click(
      find.widgetWithText(DropdownButtonFormField<String>, 'الشركة'),
    );
    await tester.clickText('تويوتا');
    await tester.scrollTo(find.textContaining('لم يوافقوا'));
    await tester.clickText('إرسال');
    await tester.tap(inDialog('إرسال'));
    await tester.settle();
    final [kind, title, _, audience, entity] = server.calls['sendBroadcast']!;
    expect(
      [kind, title, audience, entity],
      [
        BroadcastKind.product,
        filter.nameAr,
        const Audience(to: AudienceGroup.make, makeId: 'toyota'),
        'filter',
      ],
    );
  });

  testWidgets('customers are chosen by name', (tester) async {
    await tester.pumpApp(server, location: '/messages/new');
    await tester.clickText('عيد مبارك');
    await tester.clickText('زبائن أختارهم');
    await tester.clickText('إرسال');
    expect(server.calls, isEmpty, reason: 'nobody chosen');
    await tester.clickText('اختيار الزبائن');
    expect(find.byType(CheckboxListTile), findsOneWidget);
    await tester.tap(find.byType(CheckboxListTile));
    await tester.pump();
    await tester.tap(inDialog('حفظ'));
    await tester.settle();
    expect(find.widgetWithText(InputChip, 'علي حسن'), findsOneWidget);
    await tester.clickText('إرسال');
    await tester.tap(inDialog('إرسال'));
    await tester.settle();
    expect(
      server.calls['sendBroadcast']![3],
      const Audience(to: AudienceGroup.people, ids: ['ali']),
    );
  });

  testWidgets('staff are given parts of the panel', (tester) async {
    await tester.pumpApp(server, location: '/settings/staff');
    await tester.clickText('إضافة موظف');
    await tester.fill('رقم الهاتف', '07722222222');
    await tester.tap(inDialog('حفظ'));
    await tester.settle();
    expect(server.calls, isEmpty, reason: 'nothing allowed yet');
    await tester.tap(inDialog('الطلبات'));
    await tester.pump();
    await tester.tap(inDialog('حفظ'));
    await tester.settle();
    expect(
      server.calls['saveStaff'],
      containsAll(<Object>[
        '07722222222',
        {StaffArea.orders},
        true,
      ]),
    );
  });

  testWidgets('levels are saved together', (tester) async {
    await tester.pumpApp(server, location: '/settings/levels');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'المزايا بالعربية (اختياري)').first,
      'غسيل مجاني',
    );
    await tester.settle();
    await tester.clickText('حفظ');
    final levels = server.calls['saveLevels']!.single! as List<CustomerLevel>;
    expect(levels.map((l) => l.minVisits), [3, 8, 15]);
  });

  group('safety', () {
    testWidgets('other devices are signed out', (tester) async {
      await tester.pumpApp(server, location: '/settings/security');
      expect(find.text('Safari · iOS'), findsOneWidget);
      await tester.clickText('تسجيل الخروج من كل الأجهزة الأخرى');
      expect(server.calls['endSessions'], [null]);
      expect(find.text('Safari · iOS'), findsNothing);
    });

    testWidgets('locks after a while, dialogs included', (tester) async {
      await tester.pumpApp(server, location: '/settings/staff');
      await tester.clickText('إضافة موظف');
      expect(find.byType(AlertDialog), findsOneWidget);
      // Time in tests moves only for timers, so the last use is set back.
      final container = ProviderScope.containerOf(
        tester.element(find.byType(AlertDialog)),
      );
      await container
          .read(keyValueStoreProvider)
          .setString(
            'lock.last_use',
            DateTime.now()
                .toUtc()
                .subtract(const Duration(minutes: 31))
                .toIso8601String(),
          );
      await tester.pump(const Duration(minutes: 31));
      await tester.settle();
      expect(find.text('اللوحة مقفلة'), findsOneWidget);
      expect(find.byType(AlertDialog), findsNothing);

      await tester.enterText(find.byType(TextFormField), '123456');
      await tester.tap(find.text('تأكيد'));
      await tester.settle();
      expect(server.calls['verify'], ['123456', null]);
      expect(find.text('اللوحة مقفلة'), findsNothing);
      expect(find.byType(AlertDialog), findsOneWidget, reason: 'as it was');
    });

    testWidgets('opens locked when left long ago', (tester) async {
      final store = InMemoryStore();
      await store.setString('lock.last_use', '2026-01-01T00:00:00Z');
      await tester.pumpApp(server, kept: store);
      expect(find.text('اللوحة مقفلة'), findsOneWidget);
      expect(find.text('علي حسن'), findsNothing);
    });
  });

  test('digits typed in Arabic are understood', () {
    expect(westernDigits('٧٠٠٠'), '7000');
  });

  testWidgets('a change on the server shows without a refresh', (tester) async {
    await tester.pumpApp(server, location: '/orders/view/order');
    expect(find.text('قيد التجهيز'), findsNothing);
    server
      ..order = orderWith(OrderStatus.preparing)
      ..changes.add('orders');
    await tester.pump(const Duration(seconds: 1));
    await tester.settle();
    expect(find.text('قيد التجهيز'), findsWidgets);
  });

  testWidgets('a coupon is saved in the form the server reads', (tester) async {
    await tester.pumpApp(server, location: '/offers/coupons/new');
    await tester.fill('رمز الكوبون', ' eid ٢٠');
    await tester.clickText('حفظ');
    expect(server.calls, isEmpty, reason: 'the percentage is missing');
    await tester.fill('نسبة الخصم (%)', '20');
    await tester.fill('عدد الاستخدامات الكلي (اختياري)', '100');
    await tester.clickText('حفظ');
    final coupon = server.calls['saveCoupon']!.first! as Coupon;
    expect(coupon.code, 'EID20');
    expect(coupon.percent, 20);
    expect(coupon.amount, isNull);
    expect(coupon.maxUses, 100);
    expect(coupon.toJson(), isNot(contains('uses')));
  });

  testWidgets('a discount keeps its last day', (tester) async {
    await tester.pumpApp(server, location: '/products/view/filter');
    expect(find.text('آخر يوم للتخفيض (اختياري)'), findsNothing);
    await tester.fill('السعر قبل التخفيض (د.ع)', '20000');
    await tester.pump();
    await tester.clickText('آخر يوم للتخفيض (اختياري)');
    await tester.tap(find.text('حسنًا'));
    await tester.settle();
    await tester.clickText('حفظ');
    final product = server.calls['saveProduct']!.first! as Product;
    final today = baghdadToday();
    expect(
      baghdadTime(product.discountEndsAt!),
      DateTime(today.year, today.month, today.day + 1),
    );
  });
}
