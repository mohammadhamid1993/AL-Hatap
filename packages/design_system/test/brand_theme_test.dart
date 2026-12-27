import 'dart:math';

import 'package:design_system/design_system.dart';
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
    expect(BrandTheme.dark.colorScheme.surface, const Color(0xFF0B1A2D));
    expect(BrandTheme.dark.colorScheme.primary, const Color(0xFFFBBF24));
    expect(BrandTheme.light.brightness, Brightness.light);
    expect(BrandTheme.light.colorScheme.primary, const Color(0xFF0B1A2D));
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
      ]) {
        expect(
          contrast(foreground, background),
          greaterThanOrEqualTo(4.5),
          reason: '$foreground on $background (${theme.brightness})',
        );
      }
    }
  });
}
