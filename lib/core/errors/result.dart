import 'failures.dart';

/// Result pattern using sealed classes for type-safe error handling
/// Use this as return type for all API calls and business logic
sealed class Result<T> {
  const Result();

  /// Check if result is success
  bool get isSuccess => this is Success<T>;

  /// Check if result is error
  bool get isError => this is Error<T>;

  /// Get data if success, null otherwise
  T? get dataOrNull => switch (this) {
    Success<T>(:final data) => data,
    Error<T>() => null,
  };

  /// Get failure if error, null otherwise
  Failure? get failureOrNull => switch (this) {
    Success<T>() => null,
    Error<T>(:final failure) => failure,
  };

  /// Transform data if success
  Result<R> map<R>(R Function(T data) transform) => switch (this) {
    Success<T>(:final data) => Success(transform(data)),
    Error<T>(:final failure) => Error(failure),
  };

  /// Transform to another Result if success
  Result<R> flatMap<R>(Result<R> Function(T data) transform) => switch (this) {
    Success<T>(:final data) => transform(data),
    Error<T>(:final failure) => Error(failure),
  };

  /// Execute callback based on result type
  R fold<R>({
    required R Function(T data) onSuccess,
    required R Function(Failure failure) onError,
  }) => switch (this) {
    Success<T>(:final data) => onSuccess(data),
    Error<T>(:final failure) => onError(failure),
  };

  /// Execute side effect on success
  Result<T> onSuccess(void Function(T data) action) {
    if (this is Success<T>) {
      action((this as Success<T>).data);
    }
    return this;
  }

  /// Execute side effect on error
  Result<T> onError(void Function(Failure failure) action) {
    if (this is Error<T>) {
      action((this as Error<T>).failure);
    }
    return this;
  }
}

/// Success result containing data
class Success<T> extends Result<T> {
  const Success(this.data);
  final T data;

  @override
  String toString() => 'Success: $data';
}

/// Error result containing failure
class Error<T> extends Result<T> {
  const Error(this.failure);
  final Failure failure;

  @override
  String toString() => 'Error: ${failure.message}';
}

/// Extension for easy Result creation
extension ResultExtension<T> on T {
  Result<T> toSuccess() => Success(this);
}

extension FailureExtension on Failure {
  Result<T> toError<T>() => Error<T>(this);
}
