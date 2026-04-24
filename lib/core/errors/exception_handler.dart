import 'dart:async';
import 'dart:io';
import 'failures.dart';
import 'result.dart';

/// Exception handler for converting exceptions to Failures
class ExceptionHandler {
  /// Convert any exception to appropriate Failure type
  static Failure handle(dynamic exception) {
    if (exception is SocketException) {
      return const NetworkFailure();
    }

    if (exception is TimeoutException) {
      return const TimeoutFailure();
    }

    if (exception is FormatException) {
      return UnknownFailure(
        message: 'Invalid data format.',
        originalError: exception,
      );
    }

    if (exception is Failure) {
      return exception;
    }

    return UnknownFailure(
      message: exception.toString(),
      originalError: exception,
    );
  }

  /// Wrap async function call with error handling
  /// Returns Result instead of throwing exceptions
  static Future<Result<T>> guard<T>(Future<T> Function() call) async {
    try {
      final result = await call();
      return Success(result);
    } catch (e) {
      return Error(handle(e));
    }
  }

  /// Wrap sync function call with error handling
  static Result<T> guardSync<T>(T Function() call) {
    try {
      final result = call();
      return Success(result);
    } catch (e) {
      return Error(handle(e));
    }
  }
}
