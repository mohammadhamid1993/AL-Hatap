import 'package:material_ui/material_ui.dart';

import 'layout.dart';

/// Scrollable page body with a heading, consistent padding and a readable
/// maximum width. Shows a back button when there is somewhere to go back to.
class PageFrame extends StatelessWidget {
  const PageFrame({
    required this.title,
    required this.children,
    this.maxWidth = 1120,
    this.actions = const [],
    this.onRefresh,
    super.key,
  });

  final String title;
  final List<Widget> children;
  final double maxWidth;

  /// Shown at the end of the heading.
  final List<Widget> actions;

  /// Adds pull-to-refresh.
  final Future<void> Function()? onRefresh;

  @override
  Widget build(BuildContext context) {
    final padding = WindowSize.of(context).pagePadding;
    return SafeArea(
      child: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth + padding * 2),
          child: _refreshable(
            ListView(
              padding: EdgeInsets.all(padding),
              children: [
                Row(
                  spacing: Spacing.sm,
                  children: [
                    if (Navigator.canPop(context)) const BackButton(),
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(
                          title,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                      ),
                    ),
                    ...actions,
                  ],
                ),
                const SizedBox(height: Spacing.lg),
                ...children,
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _refreshable(Widget list) => onRefresh == null
      ? list
      : RefreshIndicator(onRefresh: onRefresh!, child: list);
}
