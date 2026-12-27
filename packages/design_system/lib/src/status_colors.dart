import 'package:material_ui/material_ui.dart';

/// Colours that carry meaning. Always pair them with text or an icon.
@immutable
class StatusColors extends ThemeExtension<StatusColors> {
  const StatusColors({
    required this.success,
    required this.warning,
    required this.info,
  });

  static const dark = StatusColors(
    success: Color(0xFF5FD39A),
    warning: Color(0xFFFFA45C),
    info: Color(0xFF7DB8F5),
  );

  static const light = StatusColors(
    success: Color(0xFF13693F),
    warning: Color(0xFF984200),
    info: Color(0xFF1B5E9E),
  );

  final Color success;
  final Color warning;
  final Color info;

  static StatusColors of(BuildContext context) =>
      Theme.of(context).extension<StatusColors>()!;

  @override
  StatusColors copyWith({Color? success, Color? warning, Color? info}) =>
      StatusColors(
        success: success ?? this.success,
        warning: warning ?? this.warning,
        info: info ?? this.info,
      );

  @override
  StatusColors lerp(StatusColors? other, double t) => other == null
      ? this
      : StatusColors(
          success: Color.lerp(success, other.success, t)!,
          warning: Color.lerp(warning, other.warning, t)!,
          info: Color.lerp(info, other.info, t)!,
        );
}
