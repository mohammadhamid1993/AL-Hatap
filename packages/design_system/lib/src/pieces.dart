import 'package:material_ui/material_ui.dart';

import 'brand_colors.dart';
import 'layout.dart';
import 'shapes.dart';

/// Lays children out in as many equal columns as fit, all rows as tall as
/// their content.
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({
    required this.minItemWidth,
    required this.children,
    super.key,
  });

  final double minItemWidth;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      // Large text needs wider columns.
      final minimum = MediaQuery.textScalerOf(context).scale(minItemWidth);
      final columns =
          ((constraints.maxWidth + Spacing.md) / (minimum + Spacing.md))
              .floor()
              .clamp(1, 6);
      return Column(
        spacing: Spacing.md,
        children: [
          for (var row = 0; row < children.length; row += columns)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: Spacing.md,
                children: [
                  for (var i = row; i < row + columns; i++)
                    Expanded(
                      child: i < children.length
                          ? children[i]
                          : const SizedBox.shrink(),
                    ),
                ],
              ),
            ),
        ],
      );
    },
  );
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {this.action, super.key});

  final String title;
  final Widget? action;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: Spacing.lg, bottom: Spacing.sm),
    child: Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: Spacing.xs,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleLarge),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 2,
                  children: [
                    for (final (width, color) in const [
                      (32.0, BrandColors.gold),
                      (12.0, BrandColors.red),
                    ])
                      DecoratedBox(
                        decoration: ShapeDecoration(
                          color: color,
                          shape: const SlantedBorder(),
                        ),
                        child: SizedBox(width: width, height: 4),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        ?action,
      ],
    ),
  );
}

/// A small coloured label. The colour only repeats what [label] says.
class StatusChip extends StatelessWidget {
  const StatusChip({required this.label, required this.color, super.key});

  static const tint = 0.12;

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(
      horizontal: Spacing.sm + Spacing.xs,
      vertical: Spacing.xs / 2,
    ),
    decoration: ShapeDecoration(
      shape: const SlantedBorder(),
      color: color.withValues(alpha: tint),
    ),
    child: Text(
      label,
      style: Theme.of(context).textTheme.labelMedium?.copyWith(color: color),
    ),
  );
}

/// A label with its value at the other end, wrapping when space runs out.
class InfoRow extends StatelessWidget {
  const InfoRow({
    required this.label,
    required this.value,
    this.emphasized = false,
    super.key,
  });

  final String label;
  final String value;
  final bool emphasized;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: Spacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        spacing: Spacing.md,
        children: [
          Flexible(
            child: Text(
              label,
              style: emphasized
                  ? theme.textTheme.titleMedium
                  : theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: emphasized
                  ? theme.textTheme.titleMedium
                  : theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class PaddedCard extends StatelessWidget {
  const PaddedCard({required this.children, this.onTap, super.key});

  final List<Widget> children;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(Spacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    ),
  );
}

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    required this.value,
    required this.onChanged,
    required this.decreaseLabel,
    required this.increaseLabel,
    this.max = 99,
    super.key,
  });

  final int value;
  final int max;
  final ValueChanged<int> onChanged;
  final String decreaseLabel;
  final String increaseLabel;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      IconButton(
        onPressed: value > 1 ? () => onChanged(value - 1) : null,
        icon: const Icon(Icons.remove),
        tooltip: decreaseLabel,
      ),
      ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 32),
        child: Text(
          '$value',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
      IconButton(
        onPressed: value < max ? () => onChanged(value + 1) : null,
        icon: const Icon(Icons.add),
        tooltip: increaseLabel,
      ),
    ],
  );
}

/// A rating from 1 to 5. [label] says it in words.
class Stars extends StatelessWidget {
  const Stars(this.rating, {required this.label, this.size = 20, super.key});

  final int rating;
  final String label;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Semantics(
      label: label,
      child: ExcludeSemantics(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 1; i <= 5; i++)
              Icon(
                i <= rating ? Icons.star_rounded : Icons.star_outline_rounded,
                size: size,
                color: i <= rating ? BrandColors.gold : colors.outline,
              ),
          ],
        ),
      ),
    );
  }
}
