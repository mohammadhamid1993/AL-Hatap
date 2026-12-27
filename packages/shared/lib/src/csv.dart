import 'dart:convert';
import 'dart:typed_data';

/// A table that Excel opens with Arabic intact.
Uint8List toCsv(List<List<Object>> rows) => utf8.encode(
  '\uFEFF${rows.map((row) => row.map(_cell).join(',')).join('\r\n')}\r\n',
);

String _cell(Object value) {
  if (value is num) return '$value';
  // A leading sign would make a spreadsheet run the text as a formula.
  final text = RegExp(r'^[=+\-@\t\r]').hasMatch('$value')
      ? "'$value"
      : '$value';
  return '"${text.replaceAll('"', '""')}"';
}
