/// Returns [input] as an E.164 Iraqi mobile number (`+9647XXXXXXXXX`), or null
/// when it is not one.
///
/// Accepts local (`07…`) and international (`+964`, `00964`, `964`) forms,
/// spaces and dashes, and Arabic-Indic or Persian digits. The server must apply
/// the same rule, because this one only improves feedback in the app.
String? normalizeIraqiPhone(String input) {
  final compact = _toAsciiDigits(input).replaceAll(_separators, '');
  final match = _mobile.firstMatch(compact);
  return match == null ? null : '+964${match.group(1)}';
}

/// Whitespace, dashes, brackets, and the invisible direction marks that come
/// along when a number is pasted from Arabic text.
final _separators = RegExp(r'[\s\-()\u200e\u200f\u202a-\u202e\u2066-\u2069]');

final _mobile = RegExp(r'^(?:\+964|00964|964)?0?(7\d{9})$');

String _toAsciiDigits(String input) => String.fromCharCodes(
  input.runes.map(
    (rune) => switch (rune) {
      >= 0x0660 && <= 0x0669 => rune - 0x0660 + 0x30,
      >= 0x06F0 && <= 0x06F9 => rune - 0x06F0 + 0x30,
      _ => rune,
    },
  ),
);
