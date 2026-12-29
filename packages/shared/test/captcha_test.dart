import 'package:core/core.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:services/services.dart';
import 'package:shared/shared.dart';
import 'package:webview_flutter_platform_interface/webview_flutter_platform_interface.dart';

/// Stands in for the phone's browser view and keeps what it was given.
final class _FakeWebViews extends WebViewPlatform {
  _FakeController? page;

  @override
  PlatformWebViewController createPlatformWebViewController(
    PlatformWebViewControllerCreationParams params,
  ) => page = _FakeController(params);

  @override
  PlatformNavigationDelegate createPlatformNavigationDelegate(
    PlatformNavigationDelegateCreationParams params,
  ) => _FakeDelegate(params);

  @override
  PlatformWebViewWidget createPlatformWebViewWidget(
    PlatformWebViewWidgetCreationParams params,
  ) => _FakeView(params);
}

final class _FakeController extends PlatformWebViewController {
  _FakeController(super.params) : super.implementation();

  late JavaScriptChannelParams channel;
  String? html;
  String? baseUrl;

  void answer(String text) =>
      channel.onMessageReceived(JavaScriptMessage(message: text));

  @override
  Future<void> setJavaScriptMode(JavaScriptMode mode) async {}

  @override
  Future<void> setBackgroundColor(Color color) async {}

  @override
  Future<void> addJavaScriptChannel(JavaScriptChannelParams params) async =>
      channel = params;

  @override
  Future<void> setPlatformNavigationDelegate(
    PlatformNavigationDelegate handler,
  ) async {}

  @override
  Future<void> loadHtmlString(String html, {String? baseUrl}) async {
    this.html = html;
    this.baseUrl = baseUrl;
  }
}

final class _FakeDelegate extends PlatformNavigationDelegate {
  _FakeDelegate(super.params) : super.implementation();

  @override
  Future<void> setOnNavigationRequest(
    NavigationRequestCallback onNavigationRequest,
  ) async {}
}

final class _FakeView extends PlatformWebViewWidget {
  _FakeView(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

void main() {
  late _FakeWebViews views;
  setUp(() => WebViewPlatform.instance = views = _FakeWebViews());

  /// Presses a button that asks, and collects what it was told.
  Future<List<String?>> ask(WidgetTester tester, {String? siteKey}) async {
    final answers = <String?>[];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          keyValueStoreProvider.overrideWithValue(InMemoryStore()),
          configStatusProvider.overrideWithValue(
            ConfigReady(
              AppConfig(
                environment: AppEnvironment.development,
                supabaseUrl: Uri.parse('http://localhost'),
                supabasePublishableKey: 'test',
                oneSignalAppId: null,
                turnstileSiteKey: siteKey,
              ),
            ),
          ),
        ],
        child: MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: SharedL10n.supportedLocales,
          localizationsDelegates: const [
            SharedL10n.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: Consumer(
            builder: (context, ref, _) => TextButton(
              onPressed: () async =>
                  answers.add(await ref.read(captchaProvider)(context)),
              child: const Text('ask'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('ask'));
    await tester.pumpAndSettle();
    return answers;
  }

  testWidgets('asks nothing while the check is off', (tester) async {
    expect(await ask(tester), [null]);
    expect(views.page, isNull);
  });

  testWidgets('hands over the token of the check', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final answers = await ask(tester, siteKey: 'site-key');
    expect(answers, isEmpty);
    expect(views.page!.baseUrl, 'https://al-hatap-customer.pages.dev');
    expect(views.page!.html, contains('"sitekey":"site-key","language":"ar"'));
    views.page!
      ..answer('token')
      ..answer('again');
    await tester.pumpAndSettle();
    expect(answers, ['token']);
    expect(find.byType(AlertDialog), findsNothing);
    expect(find.text('ask'), findsOneWidget);
  });

  testWidgets('gives nothing when the check fails or is closed', (
    tester,
  ) async {
    final answers = await ask(tester, siteKey: 'site-key');
    views.page!.answer('');
    await tester.pumpAndSettle();
    expect(answers, [null]);
    await tester.tap(find.text('ask'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('إلغاء'));
    await tester.pumpAndSettle();
    expect(answers, [null, null]);
  });

  testWidgets('gives up after two minutes', (tester) async {
    final answers = await ask(tester, siteKey: 'site-key');
    await tester.pump(const Duration(minutes: 2));
    await tester.pumpAndSettle();
    expect(answers, [null]);
  });
}
