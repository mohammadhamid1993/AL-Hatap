import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'brand_colors.dart';

/// A box whose sides lean like the lines under the pictures. They lean the
/// same way in both directions of writing.
class SlantedBorder extends OutlinedBorder {
  const SlantedBorder({super.side});

  /// How far the top moves over the bottom of a box this high.
  static double leanOf(double height) => height * 0.16;

  Path _path(Rect rect) {
    final lean = min(leanOf(rect.height), rect.width / 4);
    return Path()
      ..moveTo(rect.left + lean, rect.top)
      ..lineTo(rect.right, rect.top)
      ..lineTo(rect.right - lean, rect.bottom)
      ..lineTo(rect.left, rect.bottom)
      ..close();
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => _path(rect);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      _path(rect.deflate(side.strokeInset));

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none) return;
    canvas.drawPath(_path(rect.deflate(side.width / 2)), side.toPaint());
  }

  @override
  SlantedBorder copyWith({BorderSide? side}) =>
      SlantedBorder(side: side ?? this.side);

  @override
  SlantedBorder scale(double t) => SlantedBorder(side: side.scale(t));

  @override
  bool operator ==(Object other) =>
      other is SlantedBorder && other.side == side;

  @override
  int get hashCode => Object.hash(SlantedBorder, side);
}

/// The outline of the emblem.
class HexagonBorder extends OutlinedBorder {
  const HexagonBorder({super.side});

  Path _path(Rect rect) => Path()
    ..moveTo(rect.center.dx, rect.top)
    ..lineTo(rect.right, rect.top + rect.height / 4)
    ..lineTo(rect.right, rect.bottom - rect.height / 4)
    ..lineTo(rect.center.dx, rect.bottom)
    ..lineTo(rect.left, rect.bottom - rect.height / 4)
    ..lineTo(rect.left, rect.top + rect.height / 4)
    ..close();

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => _path(rect);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      _path(rect.deflate(side.strokeInset));

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    if (side.style == BorderStyle.none) return;
    canvas.drawPath(_path(rect.deflate(side.width / 2)), side.toPaint());
  }

  @override
  HexagonBorder copyWith({BorderSide? side}) =>
      HexagonBorder(side: side ?? this.side);

  @override
  HexagonBorder scale(double t) => HexagonBorder(side: side.scale(t));

  @override
  bool operator ==(Object other) =>
      other is HexagonBorder && other.side == side;

  @override
  int get hashCode => Object.hash(HexagonBorder, side);
}

/// Something small in a hexagon: an icon, a tick, a number.
class Hexagon extends StatelessWidget {
  const Hexagon({
    required this.child,
    this.size = 44,
    this.color,
    this.gradient,
    super.key,
  });

  final Widget child;

  /// Its width. It is a little higher.
  final double size;
  final Color? color;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size * 1.1,
    alignment: Alignment.center,
    decoration: ShapeDecoration(
      shape: const HexagonBorder(),
      color: gradient == null
          ? color ?? BrandColors.gold.withValues(alpha: 0.18)
          : null,
      gradient: gradient,
    ),
    child: child,
  );
}

/// The gold and red lines that fall across the page, with [below] under them.
class SlantedEdge extends StatelessWidget {
  const SlantedEdge({
    required this.below,
    this.drop = 6,
    this.thickness = 3,
    super.key,
  });

  final Color below;

  /// How much lower the lines end than they start.
  final double drop;
  final double thickness;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size(double.infinity, drop + thickness * 3 + 2),
    painter: _EdgePainter(below, drop, thickness),
  );
}

class _EdgePainter extends CustomPainter {
  const _EdgePainter(this.below, this.drop, this.thickness);

  final Color below;
  final double drop;
  final double thickness;

  @override
  void paint(Canvas canvas, Size size) {
    void band(double top, double left, double right, Color color) =>
        canvas.drawPath(
          Path()
            ..moveTo(0, top)
            ..lineTo(size.width, top + drop)
            ..lineTo(size.width, right)
            ..lineTo(0, left)
            ..close(),
          Paint()..color = color,
        );
    // Each reaches a little under the next one, so that no gap shows. They
    // stop above the lower edge, where they would shine through.
    final red = thickness;
    final end = thickness * 3;
    band(0, red + 1, red + drop + 1, BrandColors.gold);
    band(red, end + 1, end + drop + 1, BrandColors.red);
    band(end, size.height, size.height, below);
  }

  @override
  bool shouldRepaint(_EdgePainter old) =>
      old.below != below || old.drop != drop || old.thickness != thickness;
}

/// A speedometer from 0 to [target], for things that are counted. Always on
/// a dark background; what it says belongs in words beside it.
class Gauge extends StatelessWidget {
  const Gauge({required this.value, required this.target, super.key});

  final int value;
  final int target;

  static const _ratio = 300 / 226;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: AspectRatio(
      aspectRatio: _ratio,
      child: TweenAnimationBuilder(
        tween: Tween(begin: 0.0, end: value / max(target, 1)),
        duration: MediaQuery.disableAnimationsOf(context)
            ? Duration.zero
            : const Duration(milliseconds: 1100),
        curve: Curves.easeOutCubic,
        builder: (context, share, _) => CustomPaint(
          painter: _GaugePainter(
            share.clamp(0, 1).toDouble(),
            target,
            Theme.of(context).textTheme.titleMedium!,
          ),
        ),
      ),
    ),
  );
}

class _GaugePainter extends CustomPainter {
  const _GaugePainter(this.share, this.target, this.style);

  final double share;
  final int target;
  final TextStyle style;

  static const _start = 150 * pi / 180;
  static const _sweep = 240 * pi / 180;
  static const _centre = Offset(150, 150);

  static double _angle(double share) => _start + _sweep * share;
  static Offset _at(double angle, double radius) =>
      _centre + Offset.fromDirection(angle, radius);

  @override
  void paint(Canvas canvas, Size size) {
    final small = size.width < 200;
    canvas.scale(size.width / 300);
    final ring = Rect.fromCircle(center: _centre, radius: 136);
    void arc(double from, double to, Color color) => canvas.drawArc(
      ring,
      _angle(from),
      _sweep * (to - from),
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14
        ..color = color,
    );
    arc(0, 1, BrandColors.steel600);
    arc((target - 1) / target, 1, BrandColors.red);
    arc(0, share, BrandColors.gold);

    // More would not be readable.
    if (target <= 15) {
      for (var i = 0; i <= target; i++) {
        final angle = _angle(i / target);
        final last = i == target;
        final color = last ? const Color(0xFFFF6B73) : BrandColors.silver;
        canvas.drawLine(
          _at(angle, 122),
          _at(angle, 106),
          Paint()
            ..strokeWidth = small ? 4 : 3
            ..color = color,
        );
        if (small) continue;
        final number = TextPainter(
          text: TextSpan(
            text: '$i',
            style: style.copyWith(fontSize: 20, height: 1, color: color),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        number.paint(
          canvas,
          _at(angle, 88) - Offset(number.width / 2, number.height / 2),
        );
        number.dispose();
      }
    }

    final angle = _angle(share);
    final tip = _at(angle, small ? 98 : 72);
    final left = _at(angle + pi / 2, 7);
    final right = _at(angle - pi / 2, 7);
    canvas
      ..drawPath(
        Path()
          ..moveTo(tip.dx, tip.dy)
          ..lineTo(left.dx, left.dy)
          ..lineTo(right.dx, right.dy)
          ..close(),
        Paint()..color = const Color(0xFFF03540),
      )
      ..drawCircle(_centre, 15, Paint()..color = BrandColors.silver)
      ..drawCircle(_centre, 8, Paint()..color = BrandColors.steel700);
  }

  @override
  bool shouldRepaint(_GaugePainter old) =>
      old.share != share || old.target != target || old.style != style;
}
