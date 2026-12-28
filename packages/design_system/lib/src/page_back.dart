import 'package:flutter/widgets.dart';

/// Tells pages where their back button leads. The app puts it around them,
/// because only it knows where the person came from.
class PageBack extends InheritedWidget {
  const PageBack({
    required this.hasPrevious,
    required this.openedByTab,
    required this.onBack,
    required super.child,
    super.key,
  });

  /// Whether another page was open before this one.
  final bool hasPrevious;

  /// Whether the open page was chosen in the navigation, which needs no arrow
  /// back.
  final bool openedByTab;

  /// Leaves the page [context] belongs to.
  final void Function(BuildContext context) onBack;

  /// What going back from the page of [context] does, and whether an arrow
  /// offers it. Phones have their own button or gesture as well.
  static ({VoidCallback? action, bool showsArrow}) of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<PageBack>();
    final hasParent = Navigator.canPop(context);
    if (scope == null) {
      return (
        action: hasParent ? () => Navigator.maybePop(context) : null,
        showsArrow: hasParent,
      );
    }
    return (
      action: scope.hasPrevious || hasParent
          ? () => scope.onBack(context)
          : null,
      showsArrow: hasParent || (scope.hasPrevious && !scope.openedByTab),
    );
  }

  @override
  bool updateShouldNotify(PageBack oldWidget) =>
      hasPrevious != oldWidget.hasPrevious ||
      openedByTab != oldWidget.openedByTab;
}

/// Sends the phone's own back button or gesture the way of the arrow.
class PageBackScope extends StatelessWidget {
  const PageBackScope({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final managed = context.getInheritedWidgetOfExactType<PageBack>() != null;
    final action = PageBack.of(context).action;
    return PopScope(
      canPop: !managed || action == null,
      onPopInvokedWithResult: (left, _) {
        if (!left) action?.call();
      },
      child: child,
    );
  }
}
