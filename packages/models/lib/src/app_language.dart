enum AppLanguage {
  arabic('ar'),
  english('en');

  const AppLanguage(this.code);

  /// ISO 639-1 code.
  final String code;

  static const fallback = AppLanguage.arabic;

  static AppLanguage? fromCode(String? code) =>
      values.where((e) => e.code == code).firstOrNull;
}
