import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared/shared.dart';

import 'app.dart';

Future<void> main() {
  // The photographers' licence asks for their names to be shown.
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(const [
      ' Photos · الصور',
    ], await rootBundle.loadString('images/credits.txt'));
  });
  return bootstrap(const CustomerApp());
}
