/// Failure categories the UI knows how to explain.
///
/// [cause] is for diagnostics only and must never be shown to the user.
sealed class AppFailure implements Exception {
  const AppFailure({this.cause});

  final Object? cause;
}

final class NetworkFailure extends AppFailure {
  const NetworkFailure({super.cause});
}

final class UnauthorizedFailure extends AppFailure {
  const UnauthorizedFailure({super.cause});
}

final class StorageFailure extends AppFailure {
  const StorageFailure({super.cause});
}

final class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure({super.cause});
}

/// The server understood the request and refused it.
///
/// [code] is stable and translated by the apps; [detail] is optional JSON with
/// specifics, such as the new total after a price change.
final class RejectedFailure extends AppFailure {
  const RejectedFailure(this.code, {this.detail, super.cause});

  final String code;
  final Object? detail;

  @override
  String toString() => 'RejectedFailure($code)';
}
