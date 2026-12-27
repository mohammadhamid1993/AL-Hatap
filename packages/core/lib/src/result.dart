import 'app_failure.dart';

/// Outcome of an operation that is expected to fail sometimes.
sealed class Result<T> {
  const Result();
}

final class Success<T> extends Result<T> {
  const Success(this.value);

  final T value;
}

final class Failed<T> extends Result<T> {
  const Failed(this.failure);

  final AppFailure failure;
}
