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
    KeyValueStore? store,
    ConfigStatus status = const ConfigMissing(),
  }) async {
    await tester.pumpWidget(
      ProviderScope(
        key: UniqueKey(),
        overrides: [
          keyValueStoreProvider.overrideWithValue(store ?? InMemoryStore()),
          configStatusProvider.overrideWithValue(status),
        ],
        child: AlHatapApp(
          title: (_) => 'test',
          localizationsDelegate: SharedL10n.delegate,
          router: GoRouter(
            routes: [
              GoRoute(
                path: '/',
                builder: (_, _) => const Scaffold(
                  body: Column(children: [ConnectionNotice(), SettingsPanel()]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  BuildContext context(WidgetTester tester) =>
      tester.element(find.byType(SettingsPanel));
  Brightness brightness(WidgetTester tester) =>
      Theme.of(context(tester)).brightness;

  testWidgets('starts Arabic, right-to-left and dark', (tester) async {
    await pump(tester);

    expect(Directionality.of(context(tester)), TextDirection.rtl);
    expect(find.text('اللغة'), findsOneWidget);
    expect(brightness(tester), Brightness.dark);
  });

  testWidgets('language and theme survive a restart', (tester) async {
    final store = InMemoryStore();
    await pump(tester, store: store);
    await tester.tap(find.text('نهاري'));
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    void expectEnglishAndLight() {
      expect(Directionality.of(context(tester)), TextDirection.ltr);
      expect(find.text('Language'), findsOneWidget);
      expect(brightness(tester), Brightness.light);
    }

    expectEnglishAndLight();
    await pump(tester, store: store);
    expectEnglishAndLight();
  });

  testWidgets('says so when a setting cannot be saved', (tester) async {
    await pump(tester, store: _ReadOnlyStore());
    await tester.tap(find.text('نهاري'));
    await tester.pumpAndSettle();

    expect(brightness(tester), Brightness.light);
    expect(find.textContaining('تعذّر حفظه'), findsOneWidget);
  });

  testWidgets('the licence page opens', (tester) async {
    await pump(tester);
    await tester.tap(find.text('تراخيص البرمجيات'));
    await tester.pumpAndSettle();

    expect(find.byType(LicensePage), findsOneWidget);
  });

  testWidgets('the notice reports the real configuration state', (
    tester,
  ) async {
    await pump(tester);
    expect(find.text('التطبيق غير مربوط بالخادم بعد.'), findsOneWidget);

    await pump(tester, status: const ConfigInvalid([ConfigKeys.supabaseUrl]));
    expect(find.textContaining(ConfigKeys.supabaseUrl), findsOneWidget);
  });
}
