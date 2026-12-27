import 'package:customer_app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart';

void main() {
  Future<void> pump(WidgetTester tester) => tester.pumpWidget(
    ProviderScope(
      overrides: [keyValueStoreProvider.overrideWithValue(InMemoryStore())],
      child: const CustomerApp(),
    ),
  );

  testWidgets('opens on the start page', (tester) async {
    await pump(tester);
    await tester.pumpAndSettle();

    expect(find.text('مركز الحطاب لخدمة السيارات'), findsOneWidget);
    expect(find.text('تطبيق الزبائن'), findsOneWidget);
  });

  testWidgets('an unknown address offers a working way home', (tester) async {
    await pump(tester);
    await tester.pumpAndSettle();

    GoRouter.of(tester.element(find.byType(FoundationScreen)))
        .go('/does-not-exist');
    await tester.pumpAndSettle();
    expect(find.byType(NotFoundScreen), findsOneWidget);

    await tester.tap(find.text('العودة إلى الرئيسية'));
    await tester.pumpAndSettle();
    expect(find.byType(FoundationScreen), findsOneWidget);
  });
}
