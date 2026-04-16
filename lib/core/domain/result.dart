import '../error/failure.dart';

/// Typed outcome for repository and use case boundaries.
///
/// Raw [DioException] must not cross this boundary; callers map failures first.
sealed class AppResult<T> {
  const AppResult._();

  const factory AppResult.ok(T value) = AppSuccess<T>;
  const factory AppResult.err(Failure failure) = AppFailureResult<T>;

  bool get isSuccess => this is AppSuccess<T>;
  bool get isFailure => this is AppFailureResult<T>;

  T? get valueOrNull => switch (this) {
    AppSuccess<T>(:final value) => value,
    AppFailureResult<T>() => null,
  };

  Failure? get failureOrNull => switch (this) {
    AppSuccess<T>() => null,
    AppFailureResult<T>(:final failure) => failure,
  };
}

final class AppSuccess<T> extends AppResult<T> {
  const AppSuccess(this.value) : super._();

  final T value;
}

final class AppFailureResult<T> extends AppResult<T> {
  const AppFailureResult(this.failure) : super._();

  final Failure failure;
}
