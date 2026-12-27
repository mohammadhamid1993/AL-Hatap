import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart';

final class _ReadOnlyStore implements KeyValueStore {
  @override
  String? getString(String key) => null;

  @override
  Future<void> setString(String key, String value) =>
      Future.error(Exception('blocked'));
}

void main() {
  Future<void> pump(
    WidgetTester tester, {
    required KeyValueStore store,
    ConfigStatus status = const ConfigMissing(),
  }) => tester.pumpWidget(
    ProviderScope(
      key: UniqueKey(),
      overrides: [
        keyValueStoreProvider.overrideWithValue(store),
        configStatusProvider.overrideWithValue(status),
      ],
      child: AlHatapApp(
        title: 'test',
        router: GoRouter(
          routes: [
            GoRoute(
              path: '/',
              builder: (_, _) => const FoundationScreen(appName: 'اختبار'),
            ),
          ],
        ),
      ),
    ),
  );

  Brightness brightness(WidgetTester tester) =>
      Theme.of(tester.element(find.byType(FoundationScreen))).brightness;

  testWidgets('is Arabic, right-to-left and dark by default', (tester) async {
    await pump(tester, store: InMemoryStore());

    final context = tester.element(find.byType(FoundationScreen));
    expect(Directionality.of(context), TextDirection.rtl);
    expect(Localizations.localeOf(context).languageCode, 'ar');
    expect(brightness(tester), Brightness.dark);
  });

  testWidgets('the chosen theme survives a restart', (tester) async {
    final store = InMemoryStore();
    await pump(tester, store: store);
    await tester.tap(find.byTooltip('الوضع النهاري'));
    await tester.pumpAndSettle();
    expect(brightness(tester), Brightness.light);

    await pump(tester, store: store);
    await tester.pumpAndSettle();
    expect(brightness(tester), Brightness.light);
  });

  testWidgets('says so when the theme cannot be saved', (tester) async {
    await pump(tester, store: _ReadOnlyStore());
    await tester.tap(find.byTooltip('الوضع النهاري'));
    await tester.pumpAndSettle();

    expect(brightness(tester), Brightness.light);
    expect(find.textContaining('تعذّر حفظه'), findsOneWidget);
  });

  testWidgets('reports the real configuration state', (tester) async {
    await pump(tester, store: InMemoryStore());
    expect(find.text('التطبيق غير مربوط بالخادم بعد.'), findsOneWidget);

    await pump(
      tester,
      store: InMemoryStore(),
      status: const ConfigInvalid([ConfigKeys.supabaseUrl]),
    );
    expect(find.textContaining(ConfigKeys.supabaseUrl), findsOneWidget);
  });
}
