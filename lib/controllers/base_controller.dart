import 'dart:async';
import 'package:get/get.dart';
import '../core/errors/errors.dart';
import '../services/api_service.dart';
import '../utils/app_utils.dart';
import '../utils/storage_service.dart';
import '../views/auth/sign_in_screen.dart';

/// Base controller with common functionality for all controllers
/// Extend this class for consistent behavior across controllers
abstract class BaseController extends GetxController {
  // Loading state
  final RxBool isLoading = false.obs;

  // Error handling
  final Rxn<Failure> failure = Rxn<Failure>();
  final RxString errorMessage = ''.obs;
  final RxBool hasError = false.obs;

  /// Show loading indicator
  void showLoading() {
    isLoading.value = true;
    hasError.value = false;
    errorMessage.value = '';
    failure.value = null;
  }

  /// Hide loading indicator
  void hideLoading() {
    isLoading.value = false;
  }

  /// Set error state from Failure
  void setFailure(Failure f) {
    failure.value = f;
    hasError.value = true;
    errorMessage.value = f.message;
    isLoading.value = false;
  }

  /// Set error state from string message
  void setError(String message) {
    hasError.value = true;
    errorMessage.value = message;
    isLoading.value = false;
  }

  /// Clear error state
  void clearError() {
    hasError.value = false;
    errorMessage.value = '';
    failure.value = null;
  }

  /// Handle Result from API call
  /// Shows loading, handles success/error, and optionally shows snackbars
  Future<T?> handleResult<T>(
    Future<Result<T>> Function() apiCall, {
    bool showErrorSnackbar = true,
    bool showLoadingState = true,
  }) async {
    if (showLoadingState) showLoading();

    final result = await apiCall();

    if (showLoadingState) hideLoading();

    return result.fold(
      onSuccess: (data) {
        clearError();
        return data;
      },
      onError: (f) {
        // Auto-logout on auth failure (401/403)
        if (f is AuthFailure) {
          unawaited(_handleAuthFailure());
          return null;
        }
        setFailure(f);
        if (showErrorSnackbar) {
          AppUtils.showError(f.message);
        }
        return null;
      },
    );
  }

  /// Handle auth failure — clear session and navigate to sign-in
  Future<void> _handleAuthFailure() async {
    try {
      final storage = Get.find<StorageService>();
      final api = Get.find<ApiService>();

      // Clear cache and token
      await storage.logout();
      api.clearAuthToken();

      // Navigate to sign-in
      await Get.offAll(SignInScreen.new);
      AppUtils.showError('Session expired. Please login again.');
    } catch (_) {
      // Fallback: just navigate
      await Get.offAll(SignInScreen.new);
    }
  }

  /// Execute multiple API calls in parallel
  Future<List<T?>> handleMultipleResults<T>(
    List<Future<Result<T>> Function()> apiCalls, {
    bool showErrorSnackbar = true,
  }) async {
    showLoading();

    final results = await Future.wait(apiCalls.map((call) => call()));

    hideLoading();

    return results.map((result) {
      return result.fold(
        onSuccess: (data) => data,
        onError: (f) {
          if (f is AuthFailure) {
            unawaited(_handleAuthFailure());
            return null;
          }
          if (showErrorSnackbar) {
            AppUtils.showError(f.message);
          }
          return null;
        },
      );
    }).toList();
  }
}
