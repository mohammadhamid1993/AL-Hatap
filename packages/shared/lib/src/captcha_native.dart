import 'dart:async';
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../l10n/shared_l10n.dart';
import 'links.dart';

/// Cloudflare's proof that a person is asking. It has no native library, so
/// its page runs in a small dialog. Null when it was closed or cannot be
/// reached; the server then refuses.
Future<String?> askTurnstile(
  BuildContext context,
  String siteKey, {
  required String language,
}) => showDialog<String>(
  context: context,
  barrierDismissible: false,
  builder: (_) => _TurnstileDialog(siteKey: siteKey, language: language),
);

/// The page around the check. It hands its token to the `Answer` channel, or
/// an empty text when it failed.
@visibleForTesting
String turnstilePage(
  String siteKey, {
  required String language,
  required bool dark,
}) {
  final options = jsonEncode({
    'sitekey': siteKey,
    'language': language,
    'theme': dark ? 'dark' : 'light',
  });
  return '''
<!doctype html>
<meta name="viewport" content="width=device-width, initial-scale=1, user-scalable=no">
<style>html, body { margin: 0; background: transparent; line-height: 0 }</style>
<div id="check"></div>
<script>
const answer = (token) => Answer.postMessage(token);
const failed = () => { answer(''); return true; };
function start() {
  turnstile.render('#check', {
    ...$options,
    callback: answer,
    'error-callback': failed,
    'timeout-callback': failed,
    'unsupported-callback': failed,
  });
}
</script>
<script src="https://challenges.cloudflare.com/turnstile/v0/api.js?render=explicit&onload=start" onerror="failed()"></script>
''';
}

class _TurnstileDialog extends StatefulWidget {
  const _TurnstileDialog({required this.siteKey, required this.language});

  final String siteKey;
  final String language;

  @override
  State<_TurnstileDialog> createState() => _TurnstileDialogState();
}

class _TurnstileDialogState extends State<_TurnstileDialog> {
  WebViewController? _page;
  late final Timer _limit;

  @override
  void initState() {
    super.initState();
    _limit = Timer(const Duration(minutes: 2), () => _finish(''));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_page != null) return;
    final page = _page = WebViewController();
    unawaited(
      _open(
        page,
        dark: Theme.of(context).brightness == Brightness.dark,
      ).onError<Object>((_, _) => _finish('')),
    );
  }

  Future<void> _open(WebViewController page, {required bool dark}) async {
    await page.setJavaScriptMode(JavaScriptMode.unrestricted);
    await page.setBackgroundColor(Colors.transparent);
    await page.addJavaScriptChannel(
      'Answer',
      onMessageReceived: (message) => _finish(message.message),
    );
    await page.setNavigationDelegate(
      NavigationDelegate(
        // The check works in frames. Its links must not replace the page.
        onNavigationRequest: (request) =>
            !request.isMainFrame ||
                request.url == 'about:blank' ||
                Uri.tryParse(request.url)?.host == Uri.parse(customerSite).host
            ? NavigationDecision.navigate
            : NavigationDecision.prevent,
      ),
    );
    // Cloudflare answers only for the sites the key belongs to.
    await page.loadHtmlString(
      turnstilePage(widget.siteKey, language: widget.language, dark: dark),
      baseUrl: customerSite,
    );
  }

  void _finish(String token) {
    if (!mounted || !(ModalRoute.of(context)?.isCurrent ?? false)) return;
    Navigator.pop(context, token.isEmpty ? null : token);
  }

  @override
  void dispose() {
    _limit.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = SharedL10n.of(context);
    return AlertDialog(
      insetPadding: const EdgeInsets.all(12),
      contentPadding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      title: Text(l10n.captchaTitle),
      // The size Cloudflare draws its box in.
      content: SizedBox(
        width: 300,
        height: 65,
        child: WebViewWidget(controller: _page!),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}
