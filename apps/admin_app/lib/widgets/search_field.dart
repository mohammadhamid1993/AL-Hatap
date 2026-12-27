import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:shared/shared.dart';

/// Reports the text once typing pauses.
class SearchField extends StatefulWidget {
  const SearchField({required this.onChanged, this.label, super.key});

  final ValueChanged<String> onChanged;
  final String? label;

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  Timer? _typing;

  @override
  void dispose() {
    _typing?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => TextField(
    textInputAction: TextInputAction.search,
    decoration: InputDecoration(
      hintText: widget.label ?? SharedL10n.of(context).search,
      prefixIcon: const Icon(Icons.search),
    ),
    onChanged: (text) {
      _typing?.cancel();
      _typing = Timer(
        const Duration(milliseconds: 400),
        () => widget.onChanged(text),
      );
    },
  );
}
