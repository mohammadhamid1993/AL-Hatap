import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'brand_colors.dart';
import 'shapes.dart';

/// Brings [child] in from the side when it is first shown, the way the lines
/// of the brand lean. People who asked their device for less motion get it at
/// once.
class SlideIn extends StatefulWidget {
  const SlideIn({
    required this.child,
    this.order = 0,
    this.offset = const Offset(28, 14),
    super.key,
  });

  final Widget child;

  /// Later ones follow the earlier ones.
  final int order;

  /// Where it comes from, in logical pixels towards the end of the line.
  final Offset offset;

  @override
  State<SlideIn> createState() => _SlideInState();
}

class _SlideInState extends State<SlideIn> with SingleTickerProviderStateMixin {
  static const _each = 60;
  static const _length = 420;

  late final int _wait = widget.order.clamp(0, 6) * _each;
  late final _controller = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: _wait + _length),
  );
  late final _progress = CurvedAnimation(
    parent: _controller,
    curve: Interval(_wait / (_wait + _length), 1, curve: Curves.easeOutCubic),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (_controller.isDismissed) {
      unawaited(_controller.forward());
    }
  }

  @override
  void dispose() {
    _progress.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final side = Directionality.of(context) == TextDirection.rtl ? -1 : 1;
    return FadeTransition(
      opacity: _progress,
      alwaysIncludeSemantics: true,
      child: AnimatedBuilder(
        animation: _progress,
        builder: (context, child) => Transform.translate(
          offset:
              Offset(widget.offset.dx * side, widget.offset.dy) *
              (1 - _progress.value),
          child: child,
        ),
        child: widget.child,
      ),
    );
  }
}

/// Gives way a little under the finger. For things that take the tap
/// themselves.
class PressScale extends StatefulWidget {
  const PressScale({required this.child, super.key});

  final Widget child;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  bool _down = false;

  @override
  Widget build(BuildContext context) => Listener(
    onPointerDown: (_) => setState(() => _down = true),
    onPointerUp: (_) => setState(() => _down = false),
    onPointerCancel: (_) => setState(() => _down = false),
    child: Pressed(isDown: _down, child: widget.child),
  );
}

/// Quickly down, and back with a small bounce.
class Pressed extends StatelessWidget {
  const Pressed({required this.isDown, required this.child, super.key});

  final bool isDown;
  final Widget child;

  @override
  Widget build(BuildContext context) => AnimatedScale(
    scale: isDown ? 0.94 : 1,
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : Duration(milliseconds: isDown ? 80 : 260),
    curve: isDown ? Curves.easeOut : Curves.easeOutBack,
    child: child,
  );
}

/// A light that passes over [child] now and then, to draw the eye to it.
class Shine extends StatefulWidget {
  const Shine({required this.shape, required this.child, super.key});

  final ShapeBorder shape;
  final Widget child;

  @override
  State<Shine> createState() => _ShineState();
}

class _ShineState extends State<Shine> with SingleTickerProviderStateMixin {
  static const _pause = Duration(seconds: 7);

  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 750),
  );
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _timer?.cancel();
    if (MediaQuery.disableAnimationsOf(context)) return;
    _timer = Timer.periodic(_pause, (_) {
      // Not on a page behind another.
      if (TickerMode.valuesOf(context).enabled) {
        unawaited(_controller.forward(from: 0));
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CustomPaint(
    foregroundPainter: _ShinePainter(_controller, widget.shape),
    child: widget.child,
  );
}

class _ShinePainter extends CustomPainter {
  _ShinePainter(this.progress, this.shape) : super(repaint: progress);

  final Animation<double> progress;
  final ShapeBorder shape;

  @override
  void paint(Canvas canvas, Size size) {
    if (!progress.isAnimating) return;
    final lean = SlantedBorder.leanOf(size.height) * 2;
    final width = size.width * 0.3;
    final x = -width - lean + (size.width + width + lean) * progress.value;
    canvas
      ..clipPath(shape.getOuterPath(Offset.zero & size))
      ..drawPath(
        Path()
          ..moveTo(x + lean, 0)
          ..lineTo(x + lean + width, 0)
          ..lineTo(x + width, size.height)
          ..lineTo(x, size.height)
          ..close(),
        Paint()..color = const Color(0x8CFFFFFF),
      );
  }

  @override
  bool shouldRepaint(_ShinePainter old) =>
      old.progress != progress || old.shape != shape;
}

/// What a button of the theme looks like: it gives way under the finger.
Widget sportyButton(
  Set<WidgetState> states,
  Widget? child, {
  required ShapeDecoration decoration,
}) => Pressed(
  isDown: states.contains(WidgetState.pressed),
  child: DecoratedBox(decoration: decoration, child: child),
);

/// The light over gold.
const goldGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [BrandColors.brass, Color(0xFFE29D0A)],
);
