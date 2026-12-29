import 'package:admin_app/routes.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:models/models.dart';

import 'fakes.dart';
import 'harness.dart';

/// Faults people ran into once.
void main() {
  late FakeServer server;
  setUp(() => server = FakeServer());

  Future<void> open(WidgetTester tester, String location) async {
    GoRouter.of(tester.element(find.byType(PageBackScope).last)).go(location);
    await tester.settle();
  }

  testWidgets('leaving something half typed asks first', (tester) async {
    await tester.pumpApp(server, location: Routes.newProduct);
    await tester.fill('الاسم بالعربية', 'بطارية');
    await tester.click(find.byType(BackButton));
    await tester.settle();
    expect(find.text('لم تُحفظ التعديلات'), findsOneWidget);
    await tester.tap(find.text('إلغاء'));
    await tester.settle();
    expect(find.text('بطارية'), findsOneWidget);

    await tester.click(find.byType(BackButton));
    await tester.settle();
    await tester.tap(find.text('الخروج دون حفظ'));
    await tester.settle();
    expect(find.text('بطارية'), findsNothing);
  });

  testWidgets('leaving a form nobody touched does not ask', (tester) async {
    await tester.pumpApp(server, location: Routes.newProduct);
    await tester.click(find.byType(BackButton));
    await tester.settle();
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.byType(TextFormField), findsNothing);
  });

  testWidgets('a message begun for one customer is not for the next', (
    tester,
  ) async {
    await tester.pumpApp(
      server,
      location: Routes.newBroadcast(customer: 'one'),
    );
    await tester.fill('العنوان', 'خاص');
    await open(tester, Routes.newBroadcast(customer: 'two'));
    expect(find.text('خاص'), findsNothing);
  });

  testWidgets('a tap beside a dialog keeps what was typed', (tester) async {
    server.booking = bookingWith(BookingStatus.confirmed);
    await tester.pumpApp(server, location: Routes.booking('booking'));
    await tester.clickText('إلغاء الحجز');
    await tester.fill('السبب', 'المركز مغلق');
    await tester.tapAt(const Offset(5, 5));
    await tester.settle();
    expect(find.text('المركز مغلق'), findsOneWidget);
  });
}
