import 'package:material_ui/material_ui.dart';

import 'back_trail.dart';

/// A [Form] that asks before going back drops what was typed in it. Saving and
/// then calling `context.goBack()` does not ask.
class UnsavedForm extends StatefulWidget {
  const UnsavedForm({required this.formKey, required this.child, super.key});

  final GlobalKey<FormState> formKey;
  final Widget child;

  /// For what is chosen without a form field, such as a picture.
  static void changed(BuildContext context) =>
      context.findAncestorStateOfType<UnsavedFormState>()?._changed();

  @override
  State<UnsavedForm> createState() => UnsavedFormState();
}

class UnsavedFormState extends State<UnsavedForm> {
  bool _isChanged = false;
  ModalRoute<void>? _page;
  BackTrailState? _trail;

  void _changed() {
    if (_isChanged) return;
    _isChanged = true;
    if (_page case final page?) _trail?.unsaved.add(page);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _page = ModalRoute.of(context);
    _trail = context.findAncestorStateOfType<BackTrailState>();
  }

  @override
  void dispose() {
    _trail?.unsaved.remove(_page);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      Form(key: widget.formKey, onChanged: _changed, child: widget.child);
}
