import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../app_widgets/alert_box/custom_alert_dialog.dart';
import '../controllers/auth_controller.dart';
import '../services/api_endpoints.dart';
import '../services/api_service.dart';
import '../utils/app_utils.dart';
import '../views/auth/sign_in_screen.dart';
import '../views/constants/app_icons.dart';
import 'base_controller.dart';

/// Settings controller handles settings-related logic
/// Change password, etc.
class SettingsController extends BaseController {
  // Text controllers for change password
  final oldPasswordController = TextEditingController();
  final newPasswordController = TextEditingController();
  final confirmNewPasswordController = TextEditingController();

  // Form key
  final changePasswordFormKey = GlobalKey<FormState>();

  // Observable states for password visibility
  final obscureOldPassword = true.obs;
  final obscureNewPassword = true.obs;
  final obscureConfirmPassword = true.obs;

  /// Toggle old password visibility
  void toggleOldPasswordVisibility() {
    obscureOldPassword.value = !obscureOldPassword.value;
  }

  /// Toggle new password visibility
  void toggleNewPasswordVisibility() {
    obscureNewPassword.value = !obscureNewPassword.value;
  }

  /// Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  /// Change password API
  /// On success, logs out user and navigates to SignInScreen
  Future<void> changePassword() async {
    if (!(changePasswordFormKey.currentState?.validate() ?? false)) {
      return;
    }

    isLoading.value = true;

    try {
      final api = Get.find<ApiService>();

      // Prepare body
      final body = <String, dynamic>{
        'old_password': oldPasswordController.text,
        'new_password': newPasswordController.text,
        'new_password_confirmation': confirmNewPasswordController.text,
      };

      // Make post request
      final result = await api.post<Map<String, dynamic>>(
        ApiEndpoints.changePassword,
        body: body,
      );

      // Handle result
      result.fold(
        onSuccess: (data) {
          if (data['success'] == true) {
            // Show success dialog then logout
            showDialog(
              context: Get.context!,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return CustomAlertDialog(
                  img: DialogIcons.successIcon,
                  heading: 'Password Changed!',
                  subHeading:
                      'Your password has been changed successfully. Please login again.',
                  buttonName: 'Back to Login',
                  onTapped: () async {
                    // Clear fields before navigating away
                    clearFields();
                    Get.back(); // Close dialog

                    // Logout user
                    final authController = Get.find<AuthController>();
                    await authController.logout();

                    // Navigate to sign in
                    await Get.offAll(SignInScreen.new);
                  },
                );
              },
            );
          } else {
            // Handle API error
            final messages = data['message'];
            if (messages is List && messages.isNotEmpty) {
              AppUtils.showError(messages.first.toString());
            } else if (messages is String) {
              AppUtils.showError(messages);
            } else {
              AppUtils.showError('Password change failed');
            }
          }
        },
        onError: (failure) {
          AppUtils.showError(failure.message);
        },
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// Clear all fields
  void clearFields() {
    oldPasswordController.clear();
    newPasswordController.clear();
    confirmNewPasswordController.clear();
  }

  @override
  void onClose() {
    oldPasswordController.dispose();
    newPasswordController.dispose();
    confirmNewPasswordController.dispose();
    super.onClose();
  }
}
