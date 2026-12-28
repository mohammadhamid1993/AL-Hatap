import 'dart:math';

import 'package:design_system/design_system.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

double contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  return (max(la, lb) + 0.05) / (min(la, lb) + 0.05);
}

void main() {
  test('uses the brand colours', () {
    expect(BrandTheme.dark.brightness, Brightness.dark);
    expect(BrandTheme.dark.colorScheme.surface, const Color(0xFF141315));
    expect(BrandTheme.dark.colorScheme.primary, const Color(0xFFF7B916));
    expect(BrandTheme.light.brightness, Brightness.light);
    expect(BrandTheme.light.colorScheme.primary, const Color(0xFF141315));
  });

  test('text colours meet WCAG AA contrast in both themes', () {
    for (final theme in [BrandTheme.dark, BrandTheme.light]) {
      final c = theme.colorScheme;
      for (final (foreground, background) in [
        (c.onSurface, c.surface),
        (c.onSurfaceVariant, c.surface),
        (c.onSurface, c.surfaceContainerHigh),
        (c.onSurfaceVariant, c.surfaceContainerHigh),
        (c.onPrimary, c.primary),
        (c.onSecondary, c.secondary),
        (c.onInverseSurface, c.inverseSurface),
        (c.error, c.surface),
        (Colors.white, BrandColors.red),
        (Colors.white, BrandColors.maroon),
        (BrandColors.black, BrandColors.gold),
        (theme.snackBarTheme.actionTextColor!, c.inverseSurface),
        for (final status in [theme.extension<StatusColors>()!]) ...[
          (status.success, c.surface),
          (status.success, c.surfaceContainer),
          (status.warning, c.surface),
          (status.warning, c.surfaceContainer),
          (status.info, c.surface),
          (status.info, c.surfaceContainer),
          // Chips are tinted with their own colour.
          for (final color in [
            status.success,
            status.warning,
            status.info,
            c.error,
          ])
            (
              color,
              Color.alphaBlend(
                color.withValues(alpha: StatusChip.tint),
                c.surfaceContainer,
              ),
            ),
        ],
      ]) {
        expect(
          contrast(foreground, background),
          greaterThanOrEqualTo(4.5),
          reason: '$foreground on $background (${theme.brightness})',
        );
      }
    }
  });

  test('component text styles carry the brand font and a size', () {
    for (final theme in [BrandTheme.dark, BrandTheme.light]) {
      for (final style in [
        theme.textTheme.titleLarge,
        theme.appBarTheme.titleTextStyle,
      ]) {
        expect(style?.fontFamily, 'packages/design_system/HatapSansArabic');
        expect(style?.fontSize, isNotNull);
      }
    }
  });

  test('window sizes switch at the documented widths', () {
    expect(WindowSize.forWidth(599), WindowSize.compact);
    expect(WindowSize.forWidth(600), WindowSize.medium);
    expect(WindowSize.forWidth(1099), WindowSize.medium);
    expect(WindowSize.forWidth(1100), WindowSize.expanded);
  });

  testWidgets('the font licence is registered', (tester) async {
    registerFontLicense();
    final packages = await tester.runAsync(
      () => LicenseRegistry.licenses.expand((e) => e.packages).toList(),
    );
    expect(packages, contains('IBM Plex Sans Arabic'));
  });
}
