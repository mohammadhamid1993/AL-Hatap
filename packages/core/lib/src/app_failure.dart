/// Failure categories the UI knows how to explain.
///
/// [cause] is for diagnostics only and must never be shown to the user.
sealed class AppFailure {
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
