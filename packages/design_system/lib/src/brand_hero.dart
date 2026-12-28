import 'package:material_ui/material_ui.dart';

import 'brand_colors.dart';
import 'brand_logo.dart';
import 'brand_theme.dart';
import 'layout.dart';

/// Navy panel with the logo that opens a page. It looks the same in both themes, and carries
/// a tyre-tread band on its trailing edge.
class BrandHero extends StatelessWidget {
  const BrandHero({
    required this.title,
    required this.message,
    this.actions = const [],
    super.key,
  });

  final String title;
  final String message;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final compact = WindowSize.of(context) == WindowSize.compact;
    final treadWidth = compact ? 44.0 : 96.0;
    final padding = compact ? Spacing.lg : Spacing.xl;

    return Theme(
      data: BrandTheme.dark,
      child: Builder(
        builder: (context) {
          final text = Theme.of(context).textTheme;
          return Material(
            color: BrandColors.navy800,
            shape: const RoundedRectangleBorder(
              borderRadius: Radii.card,
              side: BorderSide(color: BrandColors.navy600),
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                PositionedDirectional(
                  top: 0,
                  bottom: 0,
                  end: 0,
                  width: treadWidth,
                  child: const CustomPaint(painter: _TreadPainter()),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                    padding,
                    padding,
                    treadWidth + Spacing.md,
                    padding,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      BrandLogo(width: compact ? 200 : 280),
                      const SizedBox(height: Spacing.md),
                      Text(
                        title,
                        style: compact ? text.headlineSmall : text.displaySmall,
                      ),
                      const SizedBox(height: Spacing.sm),
                      ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 520),
                        child: Text(
                          message,
                          style: text.bodyLarge?.copyWith(
                            color: BrandColors.silver,
                          ),
                        ),
                      ),
                      if (actions.isNotEmpty) ...[
                        const SizedBox(height: Spacing.lg),
                        Wrap(
                          spacing: Spacing.sm,
                          runSpacing: Spacing.sm,
                          children: actions,
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Two mirrored columns of slanted blocks, like a directional tyre tread.
class _TreadPainter extends CustomPainter {
  const _TreadPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = BrandColors.amber;
    final gap = size.width * 0.08;
    final column = (size.width - gap) / 2;
    final slant = column * 0.55;
    final block = column * 0.42;
    final step = block * 1.7;

    for (var y = -slant; y < size.height + slant; y += step) {
      canvas
        ..drawPath(
          Path()
            ..moveTo(0, y)
            ..lineTo(column, y + slant)
            ..lineTo(column, y + slant + block)
            ..lineTo(0, y + block)
            ..close(),
          paint,
        )
        ..drawPath(
          Path()
            ..moveTo(size.width, y)
            ..lineTo(size.width - column, y + slant)
            ..lineTo(size.width - column, y + slant + block)
            ..lineTo(size.width, y + block)
            ..close(),
          paint,
        );
    }
  }

  @override
  bool shouldRepaint(_TreadPainter oldDelegate) => false;
}
