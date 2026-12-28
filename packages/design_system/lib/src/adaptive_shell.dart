import 'package:material_ui/material_ui.dart';

import 'brand_colors.dart';
import 'brand_logo.dart';
import 'brand_theme.dart';
import 'layout.dart';
import 'page_frame.dart';

@immutable
class ShellDestination {
  const ShellDestination({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.waiting = 0,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;

  /// How many things there need someone. Side navigation only.
  final int waiting;
}

/// What replaces the side navigation on phones.
enum CompactNavigation {
  /// Up to five destinations.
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
    super.key,
  });

  final String brandName;
  final List<ShellDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final CompactNavigation compactNavigation;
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
              backgroundColor: BrandColors.navy800,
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
      bottomNavigationBar: compact && !drawer
          ? DecoratedBox(
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: BrandColors.navy.withValues(alpha: 0.14),
                    blurRadius: 16,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: NavigationBar(
                selectedIndex: widget.selectedIndex,
                onDestinationSelected: widget.onSelected,
                destinations: [
                  for (final item in widget.destinations)
                    NavigationDestination(
                      icon: Icon(item.icon),
                      selectedIcon: Icon(item.selectedIcon),
                      label: item.label,
                    ),
                ],
              ),
            )
          : null,
      body: compact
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
      color: BrandColors.navy800,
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
                  child: extended
                      ? BrandLogo(width: 184, label: shell.brandName)
                      : BrandLogo.emblem(label: shell.brandName),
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
        color: selected ? BrandColors.amber : Colors.transparent,
        borderRadius: Radii.control,
        child: InkWell(
          onTap: onTap,
          borderRadius: Radii.control,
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
