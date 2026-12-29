import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'adaptive_shell.dart';
import 'brand_colors.dart';
import 'brand_logo.dart';
import 'brand_theme.dart';
import 'layout.dart';
import 'motion.dart';
import 'page_back.dart';
import 'shapes.dart';

/// Gives every [PageFrame] below it a dark band with the title, and gold and
/// red lines between it and the content.
class BandedPages extends InheritedWidget {
  const BandedPages({required super.child, super.key});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<BandedPages>() != null;

  @override
  bool updateShouldNotify(BandedPages oldWidget) => false;
}

/// Takes a page back to its start and loads it again, like opening it anew.
class ReturnToTop extends ChangeNotifier {
  void call() => notifyListeners();
}

/// Scrollable page body with a heading, consistent padding and a readable
/// maximum width. Shows a back button when there is somewhere to go back to.
class PageFrame extends StatelessWidget {
  const PageFrame({
    required this.title,
    required this.children,
    this.maxWidth = 1120,
    this.actions = const [],
    this.onRefresh,
    this.returnToTop,
    this.showsEmblem = false,
    this.hero,
    this.heroAspectRatio = 1.12,
    this.bottom,
    super.key,
  });

  final String title;
  final List<Widget> children;
  final double maxWidth;

  /// Shown at the end of the heading.
  final List<Widget> actions;

  /// Adds pull-to-refresh.
  final Future<void> Function()? onRefresh;

  /// Sent by whoever wants the page at its start, such as its tab. Needs
  /// [onRefresh].
  final ReturnToTop? returnToTop;

  /// Puts the emblem next to the title, for the page that opens the app.
  final bool showsEmblem;

  /// A picture between the heading and the content.
  final Widget? hero;

  /// Of [hero] where it takes the whole width.
  final double heroAspectRatio;

  /// What the page is for, always in reach below the content.
  final Widget? bottom;

  @override
  Widget build(BuildContext context) => PageBackScope(
    child: BandedPages.of(context)
        ? _banded(context)
        : SafeArea(child: _body(context, [_heading(context), ...children])),
  );

  Widget _banded(BuildContext context) {
    final sheet = Theme.of(context).colorScheme.surface;
    final hero = this.hero;
    // On phones the picture takes the whole width, up to the top edge.
    if (hero != null && WindowSize.of(context) == WindowSize.compact) {
      return AnnotatedRegion(
        value: SystemUiOverlayStyle.light,
        child: Material(
          color: sheet,
          child: _UnderPicture(
            band: (shown) => _Band(
              title: title,
              titleShown: shown,
              showsEmblem: showsEmblem,
              onEmblem: returnToTop?.call,
              actions: actions,
            ),
            child: Column(
              children: [
                Expanded(
                  child: _body(
                    context,
                    children,
                    top: AspectRatio(
                      aspectRatio: heroAspectRatio,
                      child: _Picture(sheet: sheet, child: hero),
                    ),
                  ),
                ),
                if (bottom case final bottom?)
                  _Bottom(maxWidth: maxWidth, child: bottom),
              ],
            ),
          ),
        ),
      );
    }
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: [BrandColors.pitch, BrandColors.steel800],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _Band(
                title: title,
                showsEmblem: showsEmblem,
                onEmblem: returnToTop?.call,
                actions: actions,
              ),
              SlantedEdge(below: sheet),
              Expanded(
                child: Material(
                  color: sheet,
                  clipBehavior: Clip.hardEdge,
                  child: Column(
                    children: [
                      Expanded(
                        child: _body(context, [
                          if (hero != null)
                            Padding(
                              padding: const EdgeInsets.only(
                                bottom: Spacing.md,
                              ),
                              child: SizedBox(
                                height: 340,
                                child: _Picture(sheet: sheet, child: hero),
                              ),
                            ),
                          ...children,
                        ]),
                      ),
                      if (bottom case final bottom?)
                        _Bottom(maxWidth: maxWidth, child: bottom),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// The page itself shows what could not be loaded; the spinner only ends.
  static Future<void> _settled(Future<void> Function() refresh) async {
    try {
      await refresh();
    } on Object catch (error) {
      debugPrint('Refresh: ${error.runtimeType}');
    }
  }

  /// [top] reaches both edges, unlike [items].
  Widget _body(BuildContext context, List<Widget> items, {Widget? top}) {
    final padding = WindowSize.of(context).pagePadding;
    final banded = BandedPages.of(context);
    ListView list([ScrollController? controller]) => ListView(
      controller: controller,
      padding: EdgeInsets.only(
        top: top == null ? padding : 0,
        // Lets the end of the page pass the action of the bottom bar.
        bottom: padding + (banded ? ShellBar.actionRise : 0),
      ),
      children: [
        ?top,
        for (final (index, item) in items.indexed)
          Padding(
            // Not the key itself: a global one may be used only once.
            key: item.key == null ? null : ValueKey(item.key),
            padding: EdgeInsets.symmetric(horizontal: padding),
            child: banded ? SlideIn(order: index, child: item) : item,
          ),
        if (!banded) ?bottom,
      ],
    );
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth + padding * 2),
        child: switch ((onRefresh, returnToTop)) {
          (null, _) => list(),
          (final refresh?, null) => RefreshIndicator(
            onRefresh: () => _settled(refresh),
            child: list(),
          ),
          (final refresh?, final signal?) => _Returning(
            signal: signal,
            onRefresh: () => _settled(refresh),
            // Below the band that lies over the picture.
            edgeOffset: top == null
                ? 0
                : MediaQuery.paddingOf(context).top + 72,
            list: list,
          ),
        },
      ),
    );
  }

  Widget _heading(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: Spacing.lg),
    child: Row(
      spacing: Spacing.sm,
      children: [
        if (PageBack.of(context) case (:final action?, showsArrow: true))
          BackButton(onPressed: action),
        Expanded(
          // The actions move below a title they don't fit beside.
          child: OverflowBar(
            alignment: MainAxisAlignment.spaceBetween,
            spacing: Spacing.sm,
            overflowSpacing: Spacing.sm,
            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              if (actions.isNotEmpty)
                Wrap(
                  spacing: Spacing.sm,
                  runSpacing: Spacing.sm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: actions,
                ),
            ],
          ),
        ),
      ],
    ),
  );
}

/// Glides up when [signal] says so, and then loads the page again.
class _Returning extends StatefulWidget {
  const _Returning({
    required this.signal,
    required this.onRefresh,
    required this.edgeOffset,
    required this.list,
  });

  final ReturnToTop signal;
  final Future<void> Function() onRefresh;
  final double edgeOffset;
  final Widget Function(ScrollController controller) list;

  @override
  State<_Returning> createState() => _ReturningState();
}

class _ReturningState extends State<_Returning> {
  final _controller = ScrollController();
  final _refresh = GlobalKey<RefreshIndicatorState>();

  @override
  void initState() {
    super.initState();
    widget.signal.addListener(_schedule);
  }

  @override
  void didUpdateWidget(_Returning old) {
    super.didUpdateWidget(old);
    if (old.signal == widget.signal) return;
    old.signal.removeListener(_schedule);
    widget.signal.addListener(_schedule);
  }

  @override
  void dispose() {
    widget.signal.removeListener(_schedule);
    _controller.dispose();
    super.dispose();
  }

  /// A page behind another tab stands still until it is shown.
  void _schedule() => WidgetsBinding.instance
    ..addPostFrameCallback((_) => unawaited(_return()))
    ..ensureVisualUpdate();

  Future<void> _return() async {
    if (!mounted || !_controller.hasClients) return;
    if (_controller.offset > 0) {
      if (MediaQuery.disableAnimationsOf(context)) {
        _controller.jumpTo(0);
      } else {
        await _controller.animateTo(
          0,
          duration: const Duration(milliseconds: 650),
          curve: Curves.easeInOutCubic,
        );
      }
    }
    // Not when the person has caught the page on its way.
    if (mounted && _controller.offset <= 0) await _refresh.currentState?.show();
  }

  @override
  Widget build(BuildContext context) => RefreshIndicator(
    key: _refresh,
    onRefresh: widget.onRefresh,
    edgeOffset: widget.edgeOffset,
    child: widget.list(_controller),
  );
}

class _Band extends StatelessWidget {
  const _Band({
    required this.title,
    required this.showsEmblem,
    required this.onEmblem,
    required this.actions,
    this.titleShown = 1,
  });

  final String title;

  /// From 0 to 1. Over a picture the title waits until the page has moved.
  final double titleShown;
  final bool showsEmblem;
  final VoidCallback? onEmblem;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final size = WindowSize.of(context);
    final (action: back, :showsArrow) = PageBack.of(context);
    // A title alone sits in the middle, as far from both edges.
    final centred = size == WindowSize.compact && !showsEmblem;
    return Theme(
      data: BrandTheme.dark.copyWith(
        iconButtonTheme: IconButtonThemeData(
          style: IconButton.styleFrom(
            backgroundColor: BrandColors.steel700.withValues(alpha: 0.9),
            foregroundColor: BrandColors.gold,
            shape: const HexagonBorder(),
            fixedSize: const Size(44, 48),
            minimumSize: const Size(44, 48),
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
        ),
      ),
      // The band stays a band: its text grows less than the page's.
      child: MediaQuery.withClampedTextScaling(
        maxScaleFactor: 1.35,
        child: Builder(
          builder: (context) {
            final text = Theme.of(context).textTheme;
            return Padding(
              padding: EdgeInsets.symmetric(
                horizontal: size == WindowSize.compact
                    ? Spacing.sm
                    : size.pagePadding,
                vertical: Spacing.sm,
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 56),
                child: Row(
                  spacing: Spacing.sm,
                  children: [
                    if (showsArrow)
                      BackButton(onPressed: back)
                    else if (showsEmblem)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(
                          start: Spacing.sm,
                        ),
                        child: PressScale(
                          child: GestureDetector(
                            onTap: onEmblem,
                            // The home button does the same for readers.
                            excludeFromSemantics: true,
                            behavior: HitTestBehavior.opaque,
                            child: const SizedBox.square(
                              dimension: 48,
                              child: Center(child: BrandLogo.emblem(width: 44)),
                            ),
                          ),
                        ),
                      )
                    else if (centred)
                      SizedBox(width: 48.0 * actions.length.clamp(0, 1)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: centred
                            ? CrossAxisAlignment.center
                            : CrossAxisAlignment.start,
                        children: [
                          Semantics(
                            header: true,
                            child: Opacity(
                              opacity: titleShown,
                              alwaysIncludeSemantics: true,
                              child: Text(
                                title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                textAlign: centred ? TextAlign.center : null,
                                style: text.titleLarge?.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (actions.isEmpty && showsArrow && centred)
                      const SizedBox(width: 48),
                    if (actions.isNotEmpty)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        spacing: Spacing.sm,
                        children: actions,
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// The picture, with the page rising over its lower edge.
class _Picture extends StatelessWidget {
  const _Picture({required this.sheet, required this.child});

  final Color sheet;
  final Widget child;

  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand,
    clipBehavior: Clip.none,
    children: [
      child,
      // Keeps the status bar and the buttons readable.
      const IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.center,
              colors: [Color(0xB3141315), Color(0x00141315)],
            ),
          ),
        ),
      ),
      Positioned(
        left: 0,
        right: 0,
        // Covers the hairline between the two.
        bottom: -1,
        child: IgnorePointer(
          child: SlantedEdge(below: sheet, drop: 44, thickness: 4),
        ),
      ),
    ],
  );
}

/// Lays the band over the picture and darkens it as the page moves up.
class _UnderPicture extends StatefulWidget {
  const _UnderPicture({required this.band, required this.child});

  final Widget Function(double shown) band;
  final Widget child;

  @override
  State<_UnderPicture> createState() => _UnderPictureState();
}

class _UnderPictureState extends State<_UnderPicture> {
  final _shown = ValueNotifier<double>(0);

  @override
  void dispose() {
    _shown.dispose();
    super.dispose();
  }

  bool _moved(ScrollNotification notification) {
    if (notification.depth == 0 && notification.metrics.axis == Axis.vertical) {
      _shown.value = ((notification.metrics.pixels - 120) / 100).clamp(0, 1);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Positioned.fill(
        child: NotificationListener(
          onNotification: _moved,
          child: widget.child,
        ),
      ),
      // Without a height of its own it would cover the page and take its taps.
      Positioned(
        top: 0,
        left: 0,
        right: 0,
        child: ValueListenableBuilder(
          valueListenable: _shown,
          builder: (context, shown, _) => DecoratedBox(
            decoration: BoxDecoration(
              color: BrandColors.carbon.withValues(alpha: shown),
              border: Border(
                bottom: BorderSide(
                  color: BrandColors.gold.withValues(alpha: shown),
                  width: 2,
                ),
              ),
            ),
            child: SafeArea(bottom: false, child: widget.band(shown)),
          ),
        ),
      ),
    ],
  );
}

class _Bottom extends StatelessWidget {
  const _Bottom({required this.maxWidth, required this.child});

  final double maxWidth;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        border: Border(top: BorderSide(color: colors.outlineVariant)),
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          Spacing.md,
          Spacing.md,
          Spacing.md,
          WindowSize.of(context) == WindowSize.compact
              ? ShellBar.actionRise + Spacing.xs
              : Spacing.md,
        ),
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: SizedBox(width: double.infinity, child: child),
          ),
        ),
      ),
    );
  }
}
