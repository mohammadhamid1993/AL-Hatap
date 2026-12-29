import 'package:design_system/design_system.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../l10n/shared_l10n.dart';
import 'async_widgets.dart';
import 'back_native.dart' if (dart.library.js_interop) 'back_web.dart';

/// Remembers the pages the person went through, so that going back returns to
/// the last one wherever in the app it is. The router alone only knows the
/// page above.
class BackTrail extends StatefulWidget {
  const BackTrail({required this.router, required this.child, super.key});

  final GoRouter router;
  final Widget child;

  static BackTrailState _of(BuildContext context) =>
      context.findAncestorStateOfType<BackTrailState>()!;

  @override
  State<BackTrail> createState() => BackTrailState();
}

typedef _Visit = ({String location, bool byTab});

class BackTrailState extends State<BackTrail> {
  static const _longest = 50;

  final _visits = <_Visit>[];

  /// Pages with something typed and not saved.
  final unsaved = <ModalRoute<void>>{};
  bool _byTab = false;
  bool _instead = false;

  @override
  void initState() {
    super.initState();
    widget.router.routerDelegate.addListener(_moved);
  }

  @override
  void dispose() {
    widget.router.routerDelegate.removeListener(_moved);
    super.dispose();
  }

  String? _before([int steps = 1]) => _visits.length > steps
      ? _visits[_visits.length - 1 - steps].location
      : null;

  void _moved() {
    final here = widget.router.routerDelegate.currentConfiguration.uri
        .toString();
    if (here == _visits.lastOrNull?.location) return;
    if (_instead && _visits.isNotEmpty) {
      _visits.removeLast();
    } else if (here == _before()) {
      _visits.removeLast();
    }
    if (here != _visits.lastOrNull?.location) {
      _visits.add((location: here, byTab: _byTab));
      if (_visits.length > _longest) _visits.removeAt(0);
    }
    _byTab = _instead = false;
    // The router opens the first page while the app is being built.
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    } else {
      setState(() {});
    }
  }

  /// The arrow, or the phone's own way back.
  Future<void> _leave(BuildContext page) async {
    if (unsaved.contains(ModalRoute.of(page))) {
      final l10n = SharedL10n.of(page);
      if (!await confirm(
            page,
            title: l10n.unsavedTitle,
            message: l10n.unsavedMessage,
            action: l10n.unsavedLeave,
          ) ||
          !page.mounted) {
        return;
      }
    }
    _back(page);
  }

  void _back(BuildContext page) {
    if (_before() case final previous?) {
      if (!browserBack()) widget.router.go(previous);
      return;
    }
    // Opened from a link: the page above takes its place.
    _instead = true;
    Router.neglect(page, () => Navigator.of(page).pop());
  }

  void _goInstead(BuildContext page, String location) {
    if (location == _visits.lastOrNull?.location) return;
    if (location == _before()) {
      _back(page);
      return;
    }
    _instead = true;
    Router.neglect(page, () => widget.router.go(location));
  }

  @override
  Widget build(BuildContext context) => PageBack(
    hasPrevious: _visits.length > 1,
    openedByTab: _visits.lastOrNull?.byTab ?? true,
    onBack: _leave,
    child: widget.child,
  );
}

extension BackTrailNavigation on BuildContext {
  /// Opens [location] in place of this page, so that going back does not return
  /// to a form that is done with.
  void goInstead(String location) =>
      BackTrail._of(this)._goInstead(this, location);

  /// Returns to where the person came from, or else to the page above.
  void goBack() => BackTrail._of(this)._back(this);

  /// Call before opening a page from the navigation.
  void markTabChosen() => BackTrail._of(this)._byTab = true;
}
