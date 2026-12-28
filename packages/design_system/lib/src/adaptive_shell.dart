import 'package:material_ui/material_ui.dart';

import 'brand_colors.dart';
import 'brand_logo.dart';
import 'brand_theme.dart';
import 'layout.dart';
import 'motion.dart';
import 'page_frame.dart';
import 'shapes.dart';

@immutable
class ShellDestination {
  const ShellDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.waiting = 0,
    this.onBar = true,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;

  /// How many things there need someone. Side navigation only.
  final int waiting;

  /// Whether phones show it in the bottom bar too.
  final bool onBar;
}

/// The one thing most people open the app for.
@immutable
class ShellAction {
  const ShellAction({
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
}

/// What replaces the side navigation on phones.
enum CompactNavigation {
  /// Up to four destinations.
  bottomBar,

  /// Any number of destinations.
  drawer,
}

/// Frame shared by both apps: side navigation on wide windows, collapsed to
/// icons on medium ones, and [compactNavigation] on phones.
class AdaptiveShell extends StatefulWidget {
  const AdaptiveShell({
    required this.brandName,
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    required this.compactNavigation,
    required this.child,
    this.action,
    super.key,
  });

  final String brandName;
  final List<ShellDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final CompactNavigation compactNavigation;

  /// In the middle of the bottom bar, and on top of the side navigation.
  final ShellAction? action;
  final Widget child;

  @override
  State<AdaptiveShell> createState() => _AdaptiveShellState();
}

class _AdaptiveShellState extends State<AdaptiveShell>
    with SingleTickerProviderStateMixin {
  /// Keeps the page state when the layout switches between width classes.
  final _bodyKey = GlobalKey();

  late final _fade = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
    value: 1,
  );
  late final _opacity = CurvedAnimation(parent: _fade, curve: Curves.easeOut);

  @override
  void didUpdateWidget(AdaptiveShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex &&
        !MediaQuery.disableAnimationsOf(context)) {
      _fade.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _opacity.dispose();
    _fade.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = WindowSize.of(context);
    final compact = size == WindowSize.compact;
    final drawer =
        compact && widget.compactNavigation == CompactNavigation.drawer;
    final body = FadeTransition(
      key: _bodyKey,
      opacity: _opacity,
      child: widget.compactNavigation == CompactNavigation.bottomBar
          ? BandedPages(child: widget.child)
          : widget.child,
    );

    return Scaffold(
      appBar: drawer ? AppBar(title: Text(widget.brandName)) : null,
      drawer: drawer
          ? Drawer(
              backgroundColor: BrandColors.steel800,
              child: Builder(
                builder: (context) => _SideNavigation(
                  shell: widget,
                  extended: true,
                  onSelected: (index) {
                    Scaffold.of(context).closeDrawer();
                    widget.onSelected(index);
                  },
                ),
              ),
            )
          : null,
      bottomNavigationBar: compact && !drawer ? ShellBar(shell: widget) : null,
      // The action in the middle stands out over the page.
      extendBody: compact && !drawer,
      body: compact && !drawer
          ? Builder(
              builder: (context) => Padding(
                padding: EdgeInsets.only(
                  bottom:
                      (MediaQuery.paddingOf(context).bottom -
                              ShellBar.actionRise)
                          .clamp(0, double.infinity),
                ),
                child: MediaQuery.removePadding(
                  context: context,
                  removeBottom: true,
                  child: body,
                ),
              ),
            )
          : compact
          ? body
          : Row(
              children: [
                _SideNavigation(
                  shell: widget,
                  extended: size == WindowSize.expanded,
                  onSelected: widget.onSelected,
                ),
                Expanded(child: body),
              ],
            ),
    );
  }
}

/// The bottom bar of phones.
class ShellBar extends StatelessWidget {
  const ShellBar({required this.shell, super.key});

  final AdaptiveShell shell;

  /// How far the action rises over the bar.
  static const actionRise = 22.0;
  static const _height = 72.0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final inset = MediaQuery.viewPaddingOf(context).bottom;
    final shown = [
      for (final (index, item) in shell.destinations.indexed)
        if (item.onBar) (index, item),
    ];
    final action = shell.action;
    return MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: SizedBox(
        height: actionRise + _height + inset,
        child: Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned.fill(
              top: actionRise,
              child: Material(
                color: colors.surfaceContainer,
                shape: Border(
                  top: BorderSide(color: colors.outlineVariant, width: 2),
                ),
                child: Padding(
                  padding: EdgeInsets.only(bottom: inset),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      for (final (place, (index, item)) in shown.indexed) ...[
                        if (action != null && place == shown.length ~/ 2)
                          const Expanded(child: SizedBox()),
                        Expanded(
                          child: _BarItem(
                            item: item,
                            selected: index == shell.selectedIndex,
                            onTap: () => shell.onSelected(index),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            if (action != null) _BarAction(action),
          ],
        ),
      ),
    );
  }
}

class _BarItem extends StatelessWidget {
  const _BarItem({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final ShellDestination item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Semantics(
      button: true,
      selected: selected,
      child: PressScale(
        child: InkWell(
          onTap: onTap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 2,
            children: [
              // Gold alone would not be seen on white.
              AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOutCubic,
                decoration: ShapeDecoration(
                  shape: const SlantedBorder(),
                  color: selected
                      ? colors.secondary
                      : colors.secondary.withValues(alpha: 0),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: Spacing.md,
                    vertical: 2,
                  ),
                  child: Icon(
                    selected ? item.selectedIcon : item.icon,
                    color: selected
                        ? colors.onSecondary
                        : colors.onSurfaceVariant,
                  ),
                ),
              ),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: selected ? colors.onSurface : colors.onSurfaceVariant,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BarAction extends StatelessWidget {
  const _BarAction(this.action);

  final ShellAction action;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: PressScale(
      child: InkWell(
        onTap: action.onPressed,
        customBorder: const HexagonBorder(),
        child: SizedBox(
          width: 76,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Shine(
                shape: const HexagonBorder(),
                child: Hexagon(
                  size: 58,
                  gradient: goldGradient,
                  child: Icon(action.icon, size: 28, color: BrandColors.black),
                ),
              ),
              Text(
                action.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _SideNavigation extends StatelessWidget {
  const _SideNavigation({
    required this.shell,
    required this.extended,
    required this.onSelected,
  });

  final AdaptiveShell shell;
  final bool extended;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => Theme(
    data: BrandTheme.dark,
    child: Material(
      color: BrandColors.steel800,
      child: SafeArea(
        child: SizedBox(
          width: extended ? 248 : 80,
          child: ListView(
            padding: const EdgeInsets.symmetric(
              vertical: Spacing.lg,
              horizontal: Spacing.sm,
            ),
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: Spacing.lg),
                child: Center(
                  child: MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      // The first destination, which readers find below.
                      onTap: () => onSelected(0),
                      excludeFromSemantics: true,
                      child: extended
                          ? BrandLogo(width: 184, label: shell.brandName)
                          : BrandLogo.emblem(label: shell.brandName),
                    ),
                  ),
                ),
              ),
              if (shell.action case final action?)
                Padding(
                  padding: const EdgeInsets.only(bottom: Spacing.md),
                  child: extended
                      ? FilledButton.icon(
                          onPressed: action.onPressed,
                          icon: Icon(action.icon),
                          label: Text(action.label),
                        )
                      : Center(
                          child: IconButton(
                            onPressed: action.onPressed,
                            tooltip: action.label,
                            style: IconButton.styleFrom(
                              backgroundColor: BrandColors.gold,
                              foregroundColor: BrandColors.black,
                              shape: const HexagonBorder(),
                              fixedSize: const Size(52, 57),
                            ),
                            icon: Icon(action.icon),
                          ),
                        ),
                ),
              for (final (index, item) in shell.destinations.indexed)
                _SideItem(
                  item: item,
                  selected: index == shell.selectedIndex,
                  extended: extended,
                  onTap: () => onSelected(index),
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _SideItem extends StatelessWidget {
  const _SideItem({
    required this.item,
    required this.selected,
    required this.extended,
    required this.onTap,
  });

  final ShellDestination item;
  final bool selected;
  final bool extended;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? BrandColors.black : BrandColors.silver;
    final icon = ExcludeSemantics(
      child: Badge.count(
        count: item.waiting,
        isLabelVisible: item.waiting > 0,
        child: Icon(selected ? item.selectedIcon : item.icon, color: color),
      ),
    );

    final content = Semantics(
      button: true,
      selected: selected,
      label: extended ? null : item.label,
      value: item.waiting > 0 ? '${item.waiting}' : null,
      child: Material(
        color: selected ? BrandColors.gold : Colors.transparent,
        shape: const SlantedBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const SlantedBorder(),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 48),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: Spacing.md,
                vertical: Spacing.sm,
              ),
              child: extended
                  ? Row(
                      spacing: Spacing.md,
                      children: [
                        icon,
                        Expanded(
                          child: Text(
                            item.label,
                            style: Theme.of(context).textTheme.titleSmall
                                ?.copyWith(color: color),
                          ),
                        ),
                      ],
                    )
                  : icon,
            ),
          ),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: Spacing.xs),
      child: extended
          ? content
          : Tooltip(
              message: item.label,
              excludeFromSemantics: true,
              child: content,
            ),
    );
  }
}
