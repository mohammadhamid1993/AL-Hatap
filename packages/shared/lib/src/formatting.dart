import 'package:core/core.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';
import 'package:models/models.dart';

import '../l10n/shared_l10n.dart';

/// Iraq is at UTC+3 all year.
const _baghdadOffset = Duration(hours: 3);

/// The wall-clock time in Baghdad, wherever the device is. Only for display
/// and calendar arithmetic: it no longer marks the original instant.
DateTime baghdadTime(DateTime instant) {
  final t = instant.toUtc().add(_baghdadOffset);
  return DateTime(t.year, t.month, t.day, t.hour, t.minute, t.second);
}

/// The instant at which clocks in Baghdad show [local].
DateTime fromBaghdadTime(DateTime local) => DateTime.utc(
  local.year,
  local.month,
  local.day,
  local.hour,
  local.minute,
).subtract(_baghdadOffset);

DateTime baghdadToday() {
  final now = baghdadTime(DateTime.now());
  return DateTime(now.year, now.month, now.day);
}

extension Formatting on BuildContext {
  bool get _english => Localizations.localeOf(this).languageCode == 'en';

  /// Server text in the app's language. English is optional there.
  String pick(String arabic, String? english) =>
      _english && english != null && english.trim().isNotEmpty
      ? english
      : arabic;

  // Western digits in both languages, as on Iraqi price tags.
  String money(int amount) =>
      SharedL10n.of(this)
          .price(NumberFormat.decimalPattern('en').format(amount));

  String formatDay(DateTime local) => _dates('EEEE d MMMM', local);

  String formatWeekday(DateTime local) => _dates('EEEE', local);

  /// A calendar day with its year.
  String formatShortDay(DateTime local) => _dates('d MMMM y', local);

  /// A day of this year without the year, any other with it.
  String formatPastDay(DateTime instant) {
    final day = baghdadTime(instant);
    return day.year == baghdadToday().year
        ? _dates('d MMMM', day)
        : formatShortDay(day);
  }

  /// Only the month's name.
  String formatMonthName(DateTime local) => _dates('MMMM', local);

  String formatMonth(DateTime local) => _dates('MMMM y', local);

  String formatDate(DateTime instant) =>
      _dates('d MMMM y', baghdadTime(instant));

  String formatTime(DateTime instant) => _dates('h:mm a', baghdadTime(instant));

  String formatDateTime(DateTime instant) =>
      '${formatDate(instant)}، ${formatTime(instant)}'.replaceAll(
        '،',
        _english ? ',' : '،',
      );

  String _dates(String pattern, DateTime local) =>
      westernDigits(DateFormat(pattern, _english ? 'en' : 'ar').format(local));
}

/// Arabic digits as Western ones.
String westernDigits(String text) => text.replaceAllMapped(
  RegExp('[٠-٩]'),
  (match) => '${match[0]!.codeUnitAt(0) - 0x0660}',
);

/// [text] without the differences people do not type when they search.
String plainText(String text) =>
    westernDigits(text)
        .toLowerCase()
        .replaceAll(RegExp('[أإآ]'), 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي')
        .replaceAll(RegExp('[\u064B-\u0652]'), '')
        .trim();

extension VehicleNames on Vehicle {
  String title(BuildContext context) => [
    make == null ? otherMake : context.pick(make!.nameAr, make!.nameEn),
    model == null ? otherModel : context.pick(model!.nameAr, model!.nameEn),
    '$year',
  ].nonNulls.join(' ');
}

/// What to tell the user about [error].
String describeError(SharedL10n l10n, Object error) => switch (error) {
  NetworkFailure() => l10n.errorNetwork,
  UnauthorizedFailure() => l10n.errorSession,
  RejectedFailure(:final code) => l10n.serverError(code),
  _ => l10n.errorUnexpected,
};

/// Whether the server refused with [code].
bool isRejection(Object error, String code) =>
    error is RejectedFailure && error.code == code;
