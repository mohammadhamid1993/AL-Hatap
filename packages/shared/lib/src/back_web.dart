import 'package:web/web.dart' as web;

/// Does what the browser's own back button does.
bool browserBack() {
  web.window.history.back();
  return true;
}
