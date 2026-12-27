import 'package:material_ui/material_ui.dart';

import 'brand_colors.dart';

/// Brand colour schemes. Typography and component themes arrive in phase 2.
abstract final class BrandTheme {
  static final ThemeData dark = _build(
    ColorScheme.fromSeed(
      seedColor: BrandColors.navy,
      brightness: Brightness.dark,
      primary: BrandColors.amber,
      onPrimary: BrandColors.black,
      surface: BrandColors.navy,
      onSurface: Colors.white,
      surfaceContainerHigh: BrandColors.navyRaised,
      onSurfaceVariant: BrandColors.silver,
      outline: BrandColors.navyOutline,
    ),
  );

  static final ThemeData light = _build(
    ColorScheme.fromSeed(
      seedColor: BrandColors.navy,
      primary: BrandColors.navy,
      onPrimary: Colors.white,
      secondary: BrandColors.amber,
      onSecondary: BrandColors.black,
      surface: BrandColors.mist,
      onSurface: BrandColors.black,
      surfaceContainerHigh: Colors.white,
      onSurfaceVariant: BrandColors.slate,
    ),
  );

  static ThemeData _build(ColorScheme scheme) =>
      ThemeData(colorScheme: scheme, scaffoldBackgroundColor: scheme.surface);
}
