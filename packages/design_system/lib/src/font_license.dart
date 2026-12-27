import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

/// Adds the bundled font's licence to the in-app licence page, as OFL requires
/// it to travel with the font.
void registerFontLicense() => LicenseRegistry.addLicense(() async* {
  yield LicenseEntryWithLineBreaks(const [
    'IBM Plex Sans Arabic',
  ], await rootBundle.loadString('packages/design_system/fonts/OFL.txt'));
});
