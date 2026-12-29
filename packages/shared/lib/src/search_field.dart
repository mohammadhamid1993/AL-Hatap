import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../l10n/shared_l10n.dart';

/// Reports the text, without spaces around it, once typing pauses.
class SearchField extends StatefulWidget {
  const SearchField({
    required this.onChanged,
    this.label,
    this.autofocus = false,
    super.key,
  });

  final ValueChanged<String> onChanged;
  final String? label;
  final bool autofocus;

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  static const _pause = Duration(milliseconds: 400);

  final _text = TextEditingController();
  Timer? _typing;
  String _reported = '';

  @override
  void dispose() {
    _typing?.cancel();
    _text.dispose();
    super.dispose();
  }

  void _report() {
    _typing?.cancel();
    final text = _text.text.trim();
    if (text == _reported) return;
    _reported = text;
    widget.onChanged(text);
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: _text,
    builder: (context, value, _) => TextField(
      controller: _text,
      autofocus: widget.autofocus,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: widget.label ?? SharedL10n.of(context).search,
        prefixIcon: const Icon(Icons.search),
        suffixIcon: value.text.isEmpty
            ? null
            : IconButton(
                onPressed: () {
                  _text.clear();
                  _report();
                },
                tooltip: MaterialLocalizations.of(context).clearButtonTooltip,
                icon: const Icon(Icons.close),
              ),
      ),
      onChanged: (_) {
        _typing?.cancel();
        _typing = Timer(_pause, _report);
      },
      onSubmitted: (_) => _report(),
    ),
  );
}
