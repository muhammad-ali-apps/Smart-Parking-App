/// Base Failure class for all error types
/// Extend this for specific failure types
sealed class Failure {
  const Failure({required this.message, this.code, this.originalError});
  final String message;
  final String? code;
  final dynamic originalError;

  @override
  String toString() => 'Failure: $message (code: $code)';
}

/// Server/API related failures
class ServerFailure extends Failure {
  const ServerFailure({
    required super.message,
    super.code,
    super.originalError,
    this.statusCode,
  });

  factory ServerFailure.fromStatusCode(int statusCode, [String? message]) {
    switch (statusCode) {
      case 400:
        return ServerFailure(
          message: message ?? 'Bad Request',
          code: 'BAD_REQUEST',
          statusCode: statusCode,
        );
      case 401:
        return ServerFailure(
          message: message ?? 'Unauthorized. Please login again.',
          code: 'UNAUTHORIZED',
          statusCode: statusCode,
        );
      case 403:
        return ServerFailure(
          message: message ?? 'Access denied.',
          code: 'FORBIDDEN',
          statusCode: statusCode,
        );
      case 404:
        return ServerFailure(
          message: message ?? 'Resource not found.',
          code: 'NOT_FOUND',
          statusCode: statusCode,
        );
      case 500:
        return ServerFailure(
          message: message ?? 'Server error. Please try again later.',
          code: 'SERVER_ERROR',
          statusCode: statusCode,
        );
      default:
        return ServerFailure(
          message: message ?? 'Something went wrong.',
          code: 'UNKNOWN',
          statusCode: statusCode,
        );
    }
  }
  final int? statusCode;
}

/// Network related failures
class NetworkFailure extends Failure {
  const NetworkFailure({
    super.message = 'No internet connection. Please check your network.',
    super.code = 'NO_NETWORK',
    super.originalError,
  });
}

/// Cache/Local storage failures
class CacheFailure extends Failure {
  const CacheFailure({
    super.message = 'Unable to load cached data.',
    super.code = 'CACHE_ERROR',
    super.originalError,
  });
}

/// Validation failures
class ValidationFailure extends Failure {
  const ValidationFailure({
    required super.message,
    super.code = 'VALIDATION_ERROR',
    super.originalError,
    this.fieldErrors,
  });
  final Map<String, String>? fieldErrors;
}

/// Authentication failures
class AuthFailure extends Failure {
  const AuthFailure({
    required super.message,
    super.code = 'AUTH_ERROR',
    super.originalError,
  });

  factory AuthFailure.sessionExpired() => const AuthFailure(
    message: 'Session expired. Please login again.',
    code: 'SESSION_EXPIRED',
  );

  factory AuthFailure.invalidCredentials() => const AuthFailure(
    message: 'Invalid email or password.',
    code: 'INVALID_CREDENTIALS',
  );
}

/// Timeout failures
class TimeoutFailure extends Failure {
  const TimeoutFailure({
    super.message = 'Request timed out. Please try again.',
    super.code = 'TIMEOUT',
    super.originalError,
  });
}

/// Unknown/Generic failures
class UnknownFailure extends Failure {
  const UnknownFailure({
    super.message = 'An unexpected error occurred.',
    super.code = 'UNKNOWN',
    super.originalError,
  });
}
