import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Theme;

import 'layout.dart';
import 'pieces.dart';

/// The outline of what is about to appear.
enum SkeletonShape { cards, rows, lines }

/// Grey shapes that breathe while the content loads.
class Skeleton extends StatefulWidget {
  const Skeleton({this.shape = SkeletonShape.rows, this.label, super.key});

  final SkeletonShape shape;

  /// Read aloud instead of the shapes.
  final String? label;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late final _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
    lowerBound: 0.45,
    value: 1,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    MediaQuery.disableAnimationsOf(context)
        ? _breath.stop()
        : _breath.repeat(reverse: true);
  }

  @override
  void dispose() {
    _breath.dispose();
    super.dispose();
  }

  Widget _block(double height, {double? width, BorderRadius? radius}) =>
      Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          borderRadius: radius ?? Radii.control,
        ),
      );

  @override
  Widget build(BuildContext context) => Semantics(
    label: widget.label,
    child: FadeTransition(
      opacity: _breath,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: Spacing.sm),
        child: switch (widget.shape) {
          SkeletonShape.cards => ResponsiveGrid(
            minItemWidth: 160,
            children: [
              for (var i = 0; i < 4; i++)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: Spacing.sm,
                  children: [
                    _block(140, radius: Radii.card),
                    _block(16),
                    _block(14, width: 80),
                  ],
                ),
            ],
          ),
          SkeletonShape.rows => Column(
            spacing: Spacing.md,
            children: [
              for (var i = 0; i < 3; i++) _block(92, radius: Radii.card),
            ],
          ),
          SkeletonShape.lines => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: Spacing.sm,
            children: [_block(16), _block(16), _block(16, width: 160)],
          ),
        },
      ),
    ),
  );
}
