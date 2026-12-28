import 'package:material_ui/material_ui.dart';

import 'brand_colors.dart';
import 'layout.dart';
import 'motion.dart';
import 'shapes.dart';
import 'status_colors.dart';

abstract final class BrandTheme {
  static final ThemeData dark = _build(
    ColorScheme.fromSeed(
      seedColor: BrandColors.carbon,
      brightness: Brightness.dark,
      primary: BrandColors.gold,
      onPrimary: BrandColors.black,
      secondary: BrandColors.gold,
      onSecondary: BrandColors.black,
      surface: BrandColors.carbon,
      onSurface: Colors.white,
      onSurfaceVariant: BrandColors.silver,
      surfaceContainerLow: BrandColors.steel800,
      surfaceContainer: BrandColors.steel800,
      surfaceContainerHigh: BrandColors.steel700,
      surfaceContainerHighest: BrandColors.steel600,
      outline: BrandColors.steel400,
      outlineVariant: BrandColors.steel600,
      inverseSurface: BrandColors.mist,
      onInverseSurface: BrandColors.black,
    ),
    StatusColors.dark,
  );

  static final ThemeData light = _build(
    ColorScheme.fromSeed(
      seedColor: BrandColors.carbon,
      primary: BrandColors.carbon,
      onPrimary: Colors.white,
      secondary: BrandColors.gold,
      onSecondary: BrandColors.black,
      surface: BrandColors.mist,
      onSurface: BrandColors.black,
      onSurfaceVariant: BrandColors.ash,
      surfaceContainerLow: Colors.white,
      surfaceContainer: Colors.white,
      surfaceContainerHigh: Colors.white,
      surfaceContainerHighest: BrandColors.line,
      outline: BrandColors.steel400,
      outlineVariant: BrandColors.line,
      inverseSurface: BrandColors.carbon,
      onInverseSurface: Colors.white,
    ),
    StatusColors.light,
  );

  static const _controlShape = RoundedRectangleBorder(
    borderRadius: Radii.control,
  );
  static const _slanted = SlantedBorder();

  /// Straight, with the lower corner at the end cut off.
  static const cardShape = BeveledRectangleBorder(
    borderRadius: BorderRadiusDirectional.only(bottomEnd: Radius.circular(16)),
  );
  static const _controlSize = Size(48, 48);

  static ThemeData _build(ColorScheme scheme, StatusColors status) {
    final base = ThemeData(
      colorScheme: scheme,
      fontFamily: 'HatapSansArabic',
      package: 'design_system',
    );
    // Flutter adds font sizes only when a theme is read from context. The
    // component themes below need them now.
    final text = _textTheme(
      Typography.material2021().englishLike.merge(base.textTheme),
    );
    final buttonText = text.labelLarge;
    final light = scheme.brightness == Brightness.light;

    return base.copyWith(
      scaffoldBackgroundColor: scheme.surface,
      textTheme: text,
      extensions: [status],
      // iPhones keep their own, which follows the finger.
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.windows: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.macOS: FadeForwardsPageTransitionsBuilder(),
        },
      ),
      appBarTheme: AppBarThemeData(
        backgroundColor: scheme.surface,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: text.titleMedium?.copyWith(color: scheme.onSurface),
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainer,
        // A soft shadow lifts white cards. Dark ones need an outline.
        elevation: light ? 3 : 0,
        shadowColor: BrandColors.carbon.withValues(alpha: 0.18),
        surfaceTintColor: Colors.transparent,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: light
            ? cardShape
            : cardShape.copyWith(
                side: BorderSide(color: scheme.outlineVariant),
              ),
      ),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, space: 1),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: Colors.transparent,
          disabledBackgroundColor: Colors.transparent,
          foregroundColor: scheme.onSecondary,
          minimumSize: _controlSize,
          shape: _slanted,
          textStyle: buttonText,
          // Draws the button itself, so that all of it can move.
          backgroundBuilder: (context, states, child) => sportyButton(
            states,
            child,
            decoration: states.contains(WidgetState.disabled)
                ? ShapeDecoration(
                    shape: _slanted,
                    color: scheme.onSurface.withValues(alpha: 0.12),
                  )
                : const ShapeDecoration(
                    shape: _slanted,
                    gradient: goldGradient,
                  ),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: _controlSize,
          shape: _slanted,
          textStyle: buttonText,
          foregroundColor: scheme.onSurface,
          side: BorderSide(color: scheme.outline),
          foregroundBuilder: (context, states, child) => Pressed(
            isDown: states.contains(WidgetState.pressed),
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          minimumSize: _controlSize,
          shape: _controlShape,
          textStyle: buttonText,
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          minimumSize: _controlSize,
          shape: _controlShape,
          textStyle: buttonText,
          foregroundColor: scheme.onSurface,
          selectedBackgroundColor: scheme.secondary,
          selectedForegroundColor: scheme.onSecondary,
          side: BorderSide(color: scheme.outline),
        ),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: scheme.surfaceContainer,
        selectedColor: scheme.secondary,
        checkmarkColor: scheme.onSecondary,
        showCheckmark: false,
        shape: _slanted,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        side: BorderSide(color: scheme.outlineVariant),
        labelStyle: text.labelLarge?.copyWith(
          color: WidgetStateColor.resolveWith(
            (states) => states.contains(WidgetState.selected)
                ? scheme.onSecondary
                : scheme.onSurface,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: scheme.surfaceContainer,
        border: OutlineInputBorder(
          borderRadius: Radii.control,
          borderSide: BorderSide(color: scheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: Radii.control,
          borderSide: BorderSide(color: scheme.outline),
        ),
      ),
      dialogTheme: const DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: Radii.card),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        actionTextColor: light ? BrandColors.gold : BrandColors.maroon,
        shape: _controlShape,
      ),
    );
  }

  /// Arabic letters join, so tracking must stay at zero, and their marks need
  /// more line height than the Material defaults.
  static TextTheme _textTheme(TextTheme base) {
    TextStyle? tune(TextStyle? style, FontWeight weight, double height) =>
        style?.copyWith(fontWeight: weight, height: height, letterSpacing: 0);

    return base.copyWith(
      displaySmall: tune(base.displaySmall, FontWeight.w700, 1.35),
      headlineMedium: tune(base.headlineMedium, FontWeight.w700, 1.4),
      headlineSmall: tune(base.headlineSmall, FontWeight.w700, 1.4),
      titleLarge: tune(base.titleLarge, FontWeight.w600, 1.45),
      titleMedium: tune(base.titleMedium, FontWeight.w600, 1.5),
      titleSmall: tune(base.titleSmall, FontWeight.w600, 1.5),
      bodyLarge: tune(base.bodyLarge, FontWeight.w400, 1.65),
      bodyMedium: tune(base.bodyMedium, FontWeight.w400, 1.65),
      bodySmall: tune(base.bodySmall, FontWeight.w400, 1.6),
      labelLarge: tune(base.labelLarge, FontWeight.w600, 1.4),
      labelMedium: tune(base.labelMedium, FontWeight.w600, 1.4),
      labelSmall: tune(base.labelSmall, FontWeight.w600, 1.4),
    );
  }
}
