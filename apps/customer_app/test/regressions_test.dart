import 'package:customer_app/routes.dart';
import 'package:customer_app/widgets/common.dart';
import 'package:design_system/design_system.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

import 'fakes.dart';
import 'harness.dart';

/// Faults people ran into once.
void main() {
  late FakeServer server;
  setUp(() {
    server = FakeServer()
      ..userId = 'user'
      ..nextSlots = [DateTime.utc(2099, 1, 1, 9)];
  });

  Finder choice(String name) => find.widgetWithText(CheckboxListTile, name);

  Future<void> open(WidgetTester tester, String location) async {
    GoRouter.of(tester.element(find.byType(PageBackScope).last)).go(location);
    await tester.pumpAndSettle();
  }

  testWidgets('unliking on the list of liked products reports no error', (
    tester,
  ) async {
    server
      ..favorites = ['filter']
      ..delay = const Duration(seconds: 1);
    await tester.pumpApp(server, location: Routes.favorites);
    await tester.click(find.byTooltip('إلغاء الإعجاب'));
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(server.calls['favorite'], {'productId': 'filter', 'saved': false});
    expect(find.byType(SnackBar), findsNothing);
    expect(find.byType(ProductCard), findsNothing);
  });

  testWidgets('booking another service starts with that service', (
    tester,
  ) async {
    await tester.pumpApp(server, location: Routes.newBooking('oil'));
    expect(choice('تبديل الدهن'), findsOneWidget);
    await open(tester, Routes.newBooking('inspection'));
    expect(choice('تبديل الدهن'), findsNothing);
    expect(choice(inspection.nameAr), findsOneWidget);
  });

  testWidgets('a service no longer offered is left out of booking again', (
    tester,
  ) async {
    server.services = [oilChange];
    await tester.pumpApp(
      server,
      location: Routes.bookAgain(['gone', 'oil'], 'car'),
    );
    await tester.click(find.widgetWithText(ActionButton, 'إرسال الحجز'));
    expect(server.calls['book'], containsPair('serviceIds', ['oil']));

    await tester.pumpApp(server, location: Routes.bookAgain(['gone'], 'car'));
    expect(choice('تبديل الدهن'), findsOneWidget, reason: 'something to pick');
  });

  testWidgets('taking one thing out of the cart keeps the others in view', (
    tester,
  ) async {
    await tester.pumpApp(server, location: Routes.product('filter'));
    await tester.click(find.byIcon(Icons.add_shopping_cart));
    await tester.pump(const Duration(seconds: 6));
    await open(tester, Routes.product('wiper'));
    await tester.click(find.byIcon(Icons.add_shopping_cart));
    await open(tester, Routes.cart);
    expect(find.byIcon(Icons.delete_outline), findsNWidgets(2));
    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pump();
    expect(find.byIcon(Icons.delete_outline), findsOneWidget);
    await tester.pumpAndSettle();
  });

  testWidgets('a code typed but not applied is not forgotten', (tester) async {
    await tester.pumpApp(server, location: Routes.product('filter'));
    await tester.click(find.byIcon(Icons.add_shopping_cart));
    // Until the word about the cart is off the button.
    await tester.pump(const Duration(seconds: 6));
    await open(tester, Routes.checkout);
    await tester.fill('كوبون الخصم', 'OIL10');
    final send = find.widgetWithText(ActionButton, 'إرسال الطلب');
    await tester.click(send);
    expect(server.calls['order'], isNull, reason: 'the total is new');
    expect(find.byType(InputChip), findsOneWidget);
    await tester.click(send);
    expect(server.calls['order'], containsPair('coupon', 'OIL10'));
  });

  testWidgets('delivery says why there is nowhere to choose', (tester) async {
    server.isDown = true;
    await tester.pumpApp(server, location: Routes.product('filter'));
    await tester.click(find.byIcon(Icons.add_shopping_cart));
    await open(tester, Routes.checkout);
    await tester.clickText('توصيل');
    expect(find.byType(ErrorNotice), findsOneWidget);
    server.isDown = false;
    await tester.clickText('إعادة المحاولة');
    expect(find.byType(ErrorNotice), findsNothing);
    expect(find.byType(DropdownButtonFormField<String>), findsOneWidget);
  });

  testWidgets('moving a booking offline offers to try again', (tester) async {
    server
      ..bookings = [booking(startsAt: DateTime.utc(2099, 1, 1, 9))]
      ..isDown = true;
    await tester.pumpApp(server, location: Routes.bookingTime('booking'));
    expect(find.byType(ErrorNotice), findsOneWidget);
  });

  testWidgets('enter signs in once and shows that it works', (tester) async {
    server.userId = null;
    await tester.pumpApp(server, location: Routes.signIn());
    await tester.fill('رقم الهاتف', '07701234567');
    await tester.fill('كلمة المرور', 'password1');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();
    await tester.pumpAndSettle();
    expect(server.calls, contains('signIn'));
  });

  testWidgets('a search is cleared in one tap', (tester) async {
    await tester.pumpApp(server, location: Routes.store, size: desktop);
    await tester.enterText(find.byType(TextField), 'مساحة');
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    final all = find.byType(ProductCard).evaluate().length;
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.byType(ProductCard).evaluate().length, greaterThan(all));
  });
}
