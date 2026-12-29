import 'package:customer_app/features/home/my_car.dart';
import 'package:customer_app/routes.dart';
import 'package:customer_app/state.dart';
import 'package:customer_app/widgets/common.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';
import 'package:shared/shared.dart';

import 'fakes.dart';
import 'harness.dart';

void main() {
  late FakeServer server;
  const second = Vehicle(
    id: 'second',
    otherMake: 'سايبا',
    otherModel: 'طيبة',
    year: 2012,
    plateNumber: '777 البصرة',
  );
  final slot = DateTime.utc(2099, 1, 1, 9);

  setUp(() {
    server = FakeServer()
      ..userId = 'user'
      ..vehicles = [car, second]
      ..nextSlots = [slot];
  });

  Finder onStage(String text) => find
      .descendant(of: find.byType(CarStage), matching: find.text(text))
      .hitTestable();

  testWidgets('a guest is invited to add a car', (tester) async {
    server.userId = null;
    await tester.pumpApp(server);
    expect(onStage('أضف سيارتك'), findsOneWidget);
    await tester.clickText('إضافة سيارتي');
    expect(tester.heading, 'إضافة سيارة');
  });

  testWidgets('one car needs no switch', (tester) async {
    server.vehicles = [car];
    await tester.pumpApp(server);
    expect(onStage('تويوتا كورولا 2018'), findsOneWidget);
    expect(onStage('12345 بغداد'), findsOneWidget);
    expect(find.text('تبديل'), findsNothing);
    expect(find.text('خدمة واحدة'), findsOneWidget);
  });

  testWidgets('a swipe changes the car and what fits it', (tester) async {
    server
      ..products = [filter.copyWith(isFeatured: false)]
      ..reminders = [reminder(dueIn: -5)];
    await tester.pumpApp(server);
    expect(onStage('تويوتا كورولا 2018'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(CarFacts),
        matching: find.text('تأخر 5 أيام'),
      ),
      findsOneWidget,
    );
    final fits = find.byType(CarFits);
    await tester.scrollTo(fits);
    expect(
      find.descendant(of: fits, matching: find.text('فات موعده')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: fits, matching: find.byType(ProductCard)),
      findsOneWidget,
    );

    await tester.drag(find.byType(ListView).first, const Offset(0, 3000));
    await tester.pumpAndSettle();
    // The next page lies to the left in Arabic.
    await tester.fling(find.byType(CarStage), const Offset(300, 0), 1000);
    await tester.pumpAndSettle();
    expect(onStage('سايبا طيبة 2012'), findsOneWidget);
    expect(find.text('بعد أول تبديل'), findsOneWidget);
    expect(find.text('فات موعده'), findsNothing);
  });

  testWidgets('the car picked from the list is the one booked for', (
    tester,
  ) async {
    await tester.pumpApp(server);
    await tester.click(find.text('تبديل').hitTestable());
    expect(find.text('سياراتي: سيارتان'), findsOneWidget);
    await tester.tap(find.text('سايبا طيبة 2012').last);
    await tester.pumpAndSettle();
    expect(find.byType(BottomSheet), findsNothing);
    expect(onStage('سايبا طيبة 2012'), findsOneWidget);

    await tester.click(find.text('تبديل').hitTestable());
    await tester.tap(find.text('احجز لهذه السيارة'));
    await tester.pumpAndSettle();
    await tester.click(find.widgetWithText(CheckboxListTile, 'تبديل الدهن'));
    await tester.click(find.widgetWithText(ActionButton, 'إرسال الحجز'));
    expect(server.calls['book'], containsPair('vehicleId', 'second'));
  });

  testWidgets('the car that came last is shown first', (tester) async {
    server.bookings = [
      booking(
        startsAt: DateTime.utc(2025),
        status: BookingStatus.completed,
      ).copyWith(vehicle: second),
    ];
    await tester.pumpApp(server);
    expect(onStage('سايبا طيبة 2012'), findsOneWidget);
  });

  testWidgets('a new car is the one shown', (tester) async {
    server.vehicles = [car];
    await tester.pumpApp(server);
    await tester.clickText('حسابي');
    await tester.clickText('سياراتي');
    server.vehicles = [car, second];
    ProviderScope.containerOf(tester.element(find.byType(PageFrame).last))
        .invalidate(vehiclesProvider);
    await tester.pumpAndSettle();
    await tester.tap(find.text('الرئيسية').last);
    await tester.pumpAndSettle();
    expect(onStage('سايبا طيبة 2012'), findsOneWidget);
  });

  testWidgets('three cars fit a small screen with large text', (tester) async {
    server.vehicles = [car, second, second.copyWith(id: 'third')];
    await tester.pumpApp(
      server,
      size: const Size(320, 568),
      textScale: 2,
      location: Routes.home,
    );
    await tester.click(find.text('تبديل').hitTestable());
    expect(tester.takeException(), isNull);
  });
}
