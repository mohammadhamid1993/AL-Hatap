import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'brand_colors.dart';
import 'brand_logo.dart';
import 'brand_theme.dart';
import 'layout.dart';

/// Gives every [PageFrame] below it a navy band with the title, and the
/// content on a sheet that rises over it.
class BandedPages extends InheritedWidget {
  const BandedPages({required super.child, super.key});

  static bool of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<BandedPages>() != null;

  @override
  bool updateShouldNotify(BandedPages oldWidget) => false;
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
    this.subtitle,
    this.hero,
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

  /// A second line for the page that opens the app, next to the emblem.
  final String? subtitle;

  /// A picture between the heading and the content.
  final Widget? hero;

  /// What the page is for, always in reach below the content.
  final Widget? bottom;

  @override
  Widget build(BuildContext context) => BandedPages.of(context)
      ? _banded(context)
      : SafeArea(child: _body(context, [_heading(context), ...children]));

  Widget _banded(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final sheet = Theme.of(context).colorScheme.surface;
    final compact = WindowSize.of(context) == WindowSize.compact;
    // On phones the picture takes the whole width right under the band.
    final wideHero = hero != null && compact;
    return AnnotatedRegion(
      value: SystemUiOverlayStyle.light,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentDirectional.topStart,
            end: AlignmentDirectional.bottomEnd,
            colors: dark
                ? const [BrandColors.night, BrandColors.navy800]
                : const [BrandColors.navy, BrandColors.navy600],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              _Band(title: title, subtitle: subtitle, actions: actions),
              Expanded(
                child: Material(
                  color: sheet,
                  borderRadius: wideHero ? null : Radii.sheet,
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    children: [
                      Expanded(
                        child: _body(
                          context,
                          [
                            if (hero case final hero? when !wideHero)
                              Padding(
                                padding: const EdgeInsets.only(
                                  bottom: Spacing.md,
                                ),
                                child: ClipRRect(
                                  borderRadius: Radii.card,
                                  child: SizedBox(height: 320, child: hero),
                                ),
                              ),
                            ...children,
                          ],
                          top: wideHero
                              ? _Hero(sheet: sheet, hero: hero!)
                              : null,
                        ),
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

  /// [top] reaches both edges, unlike [items].
  Widget _body(BuildContext context, List<Widget> items, {Widget? top}) {
    final padding = WindowSize.of(context).pagePadding;
    final list = ListView(
      padding: EdgeInsets.only(top: top == null ? padding : 0, bottom: padding),
      children: [
        ?top,
        for (final item in items)
          Padding(
            // Not the key itself: a global one may be used only once.
            key: item.key == null ? null : ValueKey(item.key),
            padding: EdgeInsets.symmetric(horizontal: padding),
            child: item,
          ),
        if (!BandedPages.of(context)) ?bottom,
      ],
    );
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth + padding * 2),
        child: onRefresh == null
            ? list
            : RefreshIndicator(onRefresh: onRefresh!, child: list),
      ),
    );
  }

  Widget _heading(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: Spacing.lg),
    child: Row(
      spacing: Spacing.sm,
      children: [
        if (Navigator.canPop(context)) const BackButton(),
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

class _Band extends StatelessWidget {
  const _Band({
    required this.title,
    required this.subtitle,
    required this.actions,
  });

  final String title;
  final String? subtitle;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final size = WindowSize.of(context);
    final canPop = Navigator.canPop(context);
    // A title alone sits in the middle, as far from both edges.
    final centred = size == WindowSize.compact && subtitle == null;
    return Theme(
      data: BrandTheme.dark,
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
                    if (canPop)
                      const BackButton()
                    else if (subtitle != null)
                      const Padding(
                        padding: EdgeInsetsDirectional.only(start: Spacing.sm),
                        child: BrandLogo.emblem(width: 44),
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
                          if (subtitle case final subtitle?)
                            Text(
                              subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: text.bodySmall?.copyWith(
                                color: BrandColors.silver,
                              ),
                            ),
                        ],
                      ),
                    ),
                    if (actions.isEmpty && canPop && centred)
                      const SizedBox(width: 48),
                    if (actions.isNotEmpty)
                      Row(mainAxisSize: MainAxisSize.min, children: actions),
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

/// The picture, with the top of the sheet rising over its lower edge.
class _Hero extends StatelessWidget {
  const _Hero({required this.sheet, required this.hero});

  final Color sheet;
  final Widget hero;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: Spacing.xs),
    child: Stack(
      children: [
        AspectRatio(aspectRatio: 1.35, child: hero),
        Positioned(
          left: 0,
          right: 0,
          // Covers the hairline between the two.
          bottom: -1,
          height: 25,
          child: DecoratedBox(
            decoration: BoxDecoration(color: sheet, borderRadius: Radii.sheet),
          ),
        ),
      ],
    ),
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
        padding: const EdgeInsets.all(Spacing.md),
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
