import 'dart:ui' show PointerDeviceKind;

import 'package:flutter/widgets.dart';

abstract final class Spacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 40;
}

abstract final class Radii {
  static const control = BorderRadius.all(Radius.circular(4));
  static const card = BorderRadius.all(Radius.circular(6));
}

/// Width classes both apps lay out for.
enum WindowSize {
  /// Phones.
  compact,

  /// Tablets and small browser windows.
  medium,

  /// Desktop browsers and landscape tablets.
  expanded;

  static WindowSize of(BuildContext context) =>
      forWidth(MediaQuery.sizeOf(context).width);

  static WindowSize forWidth(double width) => switch (width) {
    < 600 => compact,
    < 1100 => medium,
    _ => expanded,
  };

  double get pagePadding => switch (this) {
    compact => Spacing.md,
    medium => Spacing.lg,
    expanded => Spacing.xl,
  };
}

/// Lets a mouse drag [child] sideways too, as a finger does.
class SideScroll extends StatelessWidget {
  const SideScroll({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => ScrollConfiguration(
    behavior: ScrollConfiguration.of(context)
        .copyWith(dragDevices: PointerDeviceKind.values.toSet()),
    child: child,
  );
}
