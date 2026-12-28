import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';
import 'dart:typed_data';

import 'package:web/web.dart';

// Not left to share_plus: it recognises browsers without a share sheet by an
// error that WebAssembly builds never see.

/// Opens the browser's share sheet, or an e-mail where there is none.
Future<void> shareText(String text) async {
  if (await _share(ShareData(text: text))) return;
  window.open('mailto:?body=${Uri.encodeComponent(text)}', '_self');
}

/// Opens the browser's share sheet, or downloads the file where there is none.
Future<void> shareFile(String name, String mimeType, Uint8List bytes) async {
  final file = File([bytes.toJS].toJS, name, FilePropertyBag(type: mimeType));
  if (await _share(ShareData(files: [file].toJS))) return;
  final url = URL.createObjectURL(file);
  final link = HTMLAnchorElement()
    ..href = url
    ..download = name;
  document.body!.append(link);
  link
    ..click()
    ..remove();
  // Until the browser has begun to copy it.
  Timer(const Duration(minutes: 1), () => URL.revokeObjectURL(url));
}

/// Whether nothing is left to do.
Future<bool> _share(ShareData data) async {
  final navigator = window.navigator;
  if (!navigator.has('canShare') || !navigator.canShare(data)) return false;
  try {
    await navigator.share(data).toDart;
    return true;
  } on Object catch (error) {
    // Closed by the person. Anything else, such as a refusal because a file
    // took long to make, calls for the other way.
    return '$error'.contains('AbortError');
  }
}
