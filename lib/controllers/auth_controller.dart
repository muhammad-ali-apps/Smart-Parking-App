import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../app_widgets/alert_box/custom_alert_dialog.dart';
import '../app_widgets/custom_bottom_nav_bar.dart';
import '../models/place_suggestion_model.dart';
import '../models/user_model.dart';
import '../services/api_endpoints.dart';
import '../services/api_service.dart';
import '../utils/app_utils.dart';
import '../utils/storage_service.dart';
import '../views/auth/email_phone_verification_screen.dart';
import '../views/auth/reset_password_screen.dart';
import '../views/auth/sign_in_screen.dart';
import '../views/constants/app_icons.dart';
import 'base_controller.dart';
import 'general_controller.dart';

/// Auth controller handles all authentication related logic
/// Login, Register, OTP verification, Forgot password etc.
class AuthController extends BaseController {
  // Text controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final otpController = TextEditingController();
  final nameController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final addressController = TextEditingController();

  // Form keys
  final loginFormKey = GlobalKey<FormState>();
  final registerFormKey = GlobalKey<FormState>();
  final signUpFormKey = GlobalKey<FormState>();
  final addressFieldKey = GlobalKey();

  // Observable states
  final obscurePassword = true.obs;
  final obscureConfirmPassword = true.obs;
  final selectedCountryCode = '+1'.obs;
  final selectedTerms = false.obs;
  final Rx<XFile?> selectedImage = Rx<XFile?>(null);
  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  // Address / Location
  final selectedLatitude = Rxn<double>();
  final selectedLongitude = Rxn<double>();

  @override
  void onClose() {
    // Note: TextEditingControllers are NOT disposed here because:
    // 1. With fenix: true, GetX may recreate this controller
    // 2. Screens like SignInScreen/SignUpScreen may still hold references
    // 3. This prevents "TextEditingController used after being disposed" errors
    // The controllers will be garbage collected when the app closes
    super.onClose();
  }

  /// Toggle password visibility
  void togglePasswordVisibility() {
    obscurePassword.value = !obscurePassword.value;
  }

  /// Called when user selects a Google Places suggestion
  void onAddressSelected(PlaceDetails details) {
    addressController.text = details.formattedAddress;
    selectedLatitude.value = details.latitude;
    selectedLongitude.value = details.longitude;
  }

  /// Login with email and password
  Future<void> loginWithEmail() async {
    if (!loginFormKey.currentState!.validate()) return;

    isLoading.value = true;

    try {
      final api = Get.find<ApiService>();

      // Prepare body
      final body = <String, dynamic>{
        'email': emailController.text.trim().toLowerCase(),
        'password': passwordController.text,
      };

      // Make post request
      final result = await api.post<Map<String, dynamic>>(
        ApiEndpoints.login,
        body: body,
      );

      // Handle result
      result.fold(
        onSuccess: (data) {
          if (data['success'] == true) {
            // Parse user data
            final userData = data['data'] as Map<String, dynamic>?;
            if (userData != null) {
              // Save user
              final user = UserModel.fromJson(
                userData['user'] as Map<String, dynamic>,
              );
              currentUser.value = user;

              // Save token
              final token = userData['access_token'] as String?;
              if (token != null) {
                api.setAuthToken(token);
                // Save to cache
                final storage = Get.find<StorageService>();
                storage.saveToken(token);
                storage.setLoggedIn(true);
              }

              // Update login state
              Get.find<GeneralController>().setLoggedIn(true, role: 'user');

              // Clear fields
              clearFields();

              // Navigate to home
              Get.offAll(CustomBottomNavBar.new);
            }
          } else {
            // Handle API error
            final messages = data['message'];
            if (messages is List && messages.isNotEmpty) {
              AppUtils.showError(messages.first.toString());
            } else if (messages is String) {
              AppUtils.showError(messages);
            } else {
              AppUtils.showError('Login failed');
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

  /// Login with phone number and password
  Future<void> loginWithPhone() async {
    if (!loginFormKey.currentState!.validate()) return;

    isLoading.value = true;

    try {
      final api = Get.find<ApiService>();

      // Prepare body
      final body = <String, dynamic>{
        'country_code': selectedCountryCode.value,
        'phone_number': phoneController.text.trim(),
        'password': passwordController.text,
      };

      // Make post request
      final result = await api.post<Map<String, dynamic>>(
        ApiEndpoints.login,
        body: body,
      );

      // Handle result
      result.fold(
        onSuccess: (data) {
          if (data['success'] == true) {
            // Parse user data
            final userData = data['data'] as Map<String, dynamic>?;
            if (userData != null) {
              // Save user
              final user = UserModel.fromJson(
                userData['user'] as Map<String, dynamic>,
              );
              currentUser.value = user;

              // Save token
              final token = userData['access_token'] as String?;
              if (token != null) {
                api.setAuthToken(token);
                // Save to cache
                final storage = Get.find<StorageService>();
                storage.saveToken(token);
                storage.setLoggedIn(true);
              }

              // Update login state
              Get.find<GeneralController>().setLoggedIn(true, role: 'user');

              // Clear fields
              clearFields();

              // Navigate to home
              Get.offAll(CustomBottomNavBar.new);
            }
          } else {
            // Handle API error
            final messages = data['message'];
            if (messages is List && messages.isNotEmpty) {
              AppUtils.showError(messages.first.toString());
            } else if (messages is String) {
              AppUtils.showError(messages);
            } else {
              AppUtils.showError('Login failed');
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

  /// Verify OTP
  Future<void> verifyOtp(String otp) async {
    final result = await handleResult(() async {
      final api = Get.find<ApiService>();
      return api.post<Map<String, dynamic>>(
        ApiEndpoints.verifyOtp,
        body: {
          'phone': '${selectedCountryCode.value}${phoneController.text.trim()}',
          'otp': otp,
        },
      );
    });

    if (result != null) {
      // Set auth token
      final token = result['token'] as String?;
      if (token != null) {
        Get.find<ApiService>().setAuthToken(token);
      }

      Get.find<GeneralController>().setLoggedIn(true, role: 'user');
      AppUtils.showSuccess('Phone verified successfully!');
      // Navigate to home
    }
  }

  /// Register new user with email - Step 1: Send OTP
  /// Stores registration data locally, navigates to OTP verification screen
  Future<void> registerWithEmail({required bool forEmail}) async {
    // Validate form first
    if (!(signUpFormKey.currentState?.validate() ?? false)) {
      return;
    }

    // Check terms acceptance
    if (!selectedTerms.value) {
      AppUtils.showError('Please accept the Terms and Conditions');
      return;
    }

    isLoading.value = true;

    try {
      final api = Get.find<ApiService>();

      // Prepare form fields
      final fields = <String, String>{
        'name': nameController.text.trim(),
        'sign_up_type': forEmail ? 'email' : 'phone',
        'password': passwordController.text,
        'password_confirmation': confirmPasswordController.text,
        'is_terms_condition': '1',
      };

      // Add email or phone based on sign up type
      if (forEmail) {
        fields['email'] = emailController.text.trim().toLowerCase();
      } else {
        fields['country_code'] = selectedCountryCode.value;
        fields['phone_number'] = phoneController.text.trim();
      }

      // Add address fields
      fields['address'] = addressController.text.trim();
      if (selectedLatitude.value != null) {
        fields['latitude'] = selectedLatitude.value.toString();
      }
      if (selectedLongitude.value != null) {
        fields['longitude'] = selectedLongitude.value.toString();
      }

      // Make multipart request (OTP will be sent)
      final result = await api.postMultipart<Map<String, dynamic>>(
        ApiEndpoints.register,
        fields: fields,
        filePath: selectedImage.value?.path,
      );

      // Handle result
      result.fold(
        onSuccess: (data) {
          if (data['success'] == true) {
            // OTP sent successfully - navigate to verification screen
            AppUtils.showSuccess('OTP sent successfully!');

            // Navigate to email verification with user's email/phone
            Get.to(
              () =>
                  EmailVerificationScreen(fromSignUp: true, forEmail: forEmail),
            );
          } else {
            // Handle API error - show error messages
            final messages = data['message'];
            if (messages is List && messages.isNotEmpty) {
              AppUtils.showError(messages.first.toString());
            } else if (messages is String) {
              AppUtils.showError(messages);
            } else {
              AppUtils.showError('Registration failed');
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

  /// Verify registration OTP - Step 2: Complete registration
  /// Sends same registration data + OTP, saves user and token on success
  Future<void> verifyRegistrationOtp({
    required String otp,
    required bool forEmail,
  }) async {
    isLoading.value = true;

    try {
      final api = Get.find<ApiService>();

      // Prepare form fields (same as registration + otp)
      final fields = <String, String>{
        'name': nameController.text.trim(),
        'sign_up_type': forEmail ? 'email' : 'phone',
        'password': passwordController.text,
        'password_confirmation': confirmPasswordController.text,
        'is_terms_condition': '1',
        'otp': otp,
      };

      // Add email or phone based on sign up type
      if (forEmail) {
        fields['email'] = emailController.text.trim().toLowerCase();
      } else {
        fields['country_code'] = selectedCountryCode.value;
        fields['phone_number'] = phoneController.text.trim();
      }

      // Add address fields
      fields['address'] = addressController.text.trim();
      if (selectedLatitude.value != null) {
        fields['latitude'] = selectedLatitude.value.toString();
      }
      if (selectedLongitude.value != null) {
        fields['longitude'] = selectedLongitude.value.toString();
      }

      // Make multipart request with OTP
      final result = await api.postMultipart<Map<String, dynamic>>(
        ApiEndpoints.register,
        fields: fields,
        filePath: selectedImage.value?.path,
      );

      // Handle result
      result.fold(
        onSuccess: (data) {
          if (data['success'] == true) {
            // Parse user data
            final userData = data['data'] as Map<String, dynamic>?;
            if (userData != null) {
              // Save user
              final user = UserModel.fromJson(
                userData['user'] as Map<String, dynamic>,
              );
              currentUser.value = user;

              // Save token
              final token = userData['access_token'] as String?;
              if (token != null) {
                api.setAuthToken(token);
                // Save to cache
                final storage = Get.find<StorageService>();
                storage.saveToken(token);
                storage.setLoggedIn(true);
              }

              // Update login state
              Get.find<GeneralController>().setLoggedIn(true, role: 'user');

              // Clear registration fields
              clearFields();

              // Show success dialog
              showDialog(
                context: Get.context!,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return CustomAlertDialog(
                    img: DialogIcons.successIcon,
                    heading: 'Success!',
                    subHeading:
                        'Congratulations! Your account has been created successfully.',
                    onTapped: () {
                      Get.offAll(CustomBottomNavBar.new);
                    },
                  );
                },
              );
            }
          } else {
            // Handle API error - show error messages
            final messages = data['message'];
            if (messages is List && messages.isNotEmpty) {
              AppUtils.showError(messages.first.toString());
            } else if (messages is String) {
              AppUtils.showError(messages);
            } else {
              AppUtils.showError('Verification failed');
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

  /// User ID from forgot password response (used in verify OTP)
  int? forgotPasswordUserId;

  /// Forgot password - sends OTP for password reset
  /// Handles both email and phone number
  Future<void> forgotPassword({required bool forEmail}) async {
    isLoading.value = true;

    try {
      final api = Get.find<ApiService>();

      // Prepare body based on email or phone
      final body = <String, dynamic>{};

      if (forEmail) {
        body['email'] = emailController.text.trim().toLowerCase();
      } else {
        body['country_code'] = selectedCountryCode.value;
        body['phone_number'] = phoneController.text.trim();
      }

      // Make post request
      final result = await api.post<Map<String, dynamic>>(
        ApiEndpoints.forgotPassword,
        body: body,
      );

      // Handle result
      result.fold(
        onSuccess: (data) {
          if (data['success'] == true) {
            // Save user_id from response for verify OTP
            final otpData = data['data'] as Map<String, dynamic>?;
            if (otpData != null) {
              final otp = otpData['otp'] as Map<String, dynamic>?;
              if (otp != null) {
                forgotPasswordUserId = otp['user_id'] as int?;
              }
            }

            AppUtils.showSuccess('OTP sent for password reset');

            // Navigate to OTP verification screen
            Get.to(
              () => EmailVerificationScreen(
                fromSignUp: false,
                forEmail: forEmail,
              ),
            );
          } else {
            // Handle API error
            final messages = data['message'];
            if (messages is List && messages.isNotEmpty) {
              AppUtils.showError(messages.first.toString());
            } else if (messages is String) {
              AppUtils.showError(messages);
            } else {
              AppUtils.showError('Failed to send OTP');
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

  /// Verify OTP for forgot password flow
  /// Sends user_id, otp, usage='forgot'
  /// On success, navigates to ResetPasswordScreen
  Future<void> verifyForgotPasswordOtp({required String otp}) async {
    isLoading.value = true;

    try {
      final api = Get.find<ApiService>();

      // Prepare body
      final body = <String, dynamic>{
        'user_id': forgotPasswordUserId.toString(),
        'otp': otp,
        'usage': 'forgot',
      };

      // Make post request
      final result = await api.post<Map<String, dynamic>>(
        ApiEndpoints.verifyOtp,
        body: body,
      );

      // Handle result
      result.fold(
        onSuccess: (data) {
          if (data['success'] == true) {
            AppUtils.showSuccess('OTP verified successfully');

            // Navigate to reset password screen
            Get.off(() => const ResetPasswordScreen());
          } else {
            // Handle API error
            final messages = data['message'];
            if (messages is List && messages.isNotEmpty) {
              AppUtils.showError(messages.first.toString());
            } else if (messages is String) {
              AppUtils.showError(messages);
            } else {
              AppUtils.showError('OTP verification failed');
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

  /// Reset password
  /// Sends user_id, password, password_confirmation
  /// On success, shows dialog and navigates to SignInScreen
  Future<void> resetPassword() async {
    isLoading.value = true;

    try {
      final api = Get.find<ApiService>();

      // Prepare body
      final body = <String, dynamic>{
        'user_id': forgotPasswordUserId.toString(),
        'password': passwordController.text,
        'password_confirmation': confirmPasswordController.text,
      };

      // Make post request
      final result = await api.post<Map<String, dynamic>>(
        ApiEndpoints.resetPassword,
        body: body,
      );

      // Handle result
      result.fold(
        onSuccess: (data) {
          if (data['success'] == true) {
            // Clear forgot password user id
            forgotPasswordUserId = null;

            // Show success dialog
            showDialog(
              context: Get.context!,
              barrierDismissible: false,
              builder: (BuildContext context) {
                return CustomAlertDialog(
                  img: DialogIcons.successIcon,
                  heading: 'Password Reset Successfully',
                  subHeading:
                      'Congratulations! Your account password has been reset successfully.',
                  onTapped: () {
                    Get.back();
                    Get.offAll(SignInScreen.new);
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
              AppUtils.showError('Password reset failed');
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

  /// Resend OTP for registration
  /// Uses email or phone from the form fields
  Future<bool> resendOtp({required bool forEmail}) async {
    final result = await handleResult(() async {
      final api = Get.find<ApiService>();
      return api.post<Map<String, dynamic>>(
        ApiEndpoints.resendOtp,
        body: {
          'email': emailController.text.trim().toLowerCase(),
          'usage': 'register',
        },
      );
    });

    if (result != null && result['success'] == true) {
      AppUtils.showSuccess('OTP sent successfully!');
      return true;
    }
    return false;
  }

  /// Edit user profile
  /// Sends name, email, phone, country_code, and optional image
  /// Updates currentUser on success
  Future<bool> editProfile({required String name, String? imagePath}) async {
    isLoading.value = true;

    try {
      final api = Get.find<ApiService>();
      final user = currentUser.value;

      // Prepare form fields
      final fields = <String, String>{
        'name': name,
        'country_code': user?.countryCode ?? '',
        'phone_number': user?.phoneNumber ?? '',
        'email': user?.email ?? '',
      };

      // Make multipart request
      final result = await api.postMultipart<Map<String, dynamic>>(
        ApiEndpoints.editProfile,
        fields: fields,
        filePath: imagePath,
      );

      bool success = false;

      // Handle result
      result.fold(
        onSuccess: (data) {
          if (data['success'] == true) {
            // Parse updated user data
            final userData = data['data'] as Map<String, dynamic>?;
            if (userData != null) {
              final updatedUser = UserModel.fromJson(userData);
              currentUser.value = updatedUser;
            }
            success = true;
          } else {
            // Handle API error
            final messages = data['message'];
            if (messages is List && messages.isNotEmpty) {
              AppUtils.showError(messages.first.toString());
            } else if (messages is String) {
              AppUtils.showError(messages);
            } else {
              AppUtils.showError('Profile update failed');
            }
          }
        },
        onError: (failure) {
          AppUtils.showError(failure.message);
        },
      );

      return success;
    } finally {
      isLoading.value = false;
    }
  }

  // ── Edit profile field (email / phone) with password + OTP ──

  /// Temporary storage for the edit-profile-field flow
  String? _editFieldType; // 'email' or 'phone'
  String? _editFieldNewValue;
  String? _editFieldPassword;
  String? _editFieldName;
  String? _editFieldImagePath;

  /// Step 1: Request edit-profile with password.
  /// On API success an OTP is sent to the new email/phone.
  Future<bool> requestEditProfileField({
    required String fieldType, // 'email' or 'phone'
    required String newValue,
    required String password,
    required String name,
    String? imagePath,
  }) async {
    isLoading.value = true;

    // Persist data for the OTP step
    _editFieldType = fieldType;
    _editFieldNewValue = newValue;
    _editFieldPassword = password;
    _editFieldName = name;
    _editFieldImagePath = imagePath;

    try {
      final api = Get.find<ApiService>();
      final user = currentUser.value;

      // Build fields
      final fields = <String, String>{'name': name, 'password': password};

      if (fieldType == 'email') {
        fields['email'] = newValue.toLowerCase();
        fields['country_code'] = user?.countryCode ?? '';
        fields['phone_number'] = user?.phoneNumber ?? '';
      } else {
        fields['email'] = user?.email ?? '';
        fields['country_code'] = newValue.split(' ').first;
        fields['phone_number'] = newValue.split(' ').length > 1
            ? newValue.split(' ').sublist(1).join()
            : newValue;
      }

      final result = await api.postMultipart<Map<String, dynamic>>(
        ApiEndpoints.editProfile,
        fields: fields,
        filePath: imagePath,
      );

      bool success = false;

      result.fold(
        onSuccess: (data) {
          if (data['success'] == true) {
            success = true;
            AppUtils.showSuccess('OTP sent successfully!');
          } else {
            final messages = data['message'];
            if (messages is List && messages.isNotEmpty) {
              AppUtils.showError(messages.first.toString());
            } else if (messages is String) {
              AppUtils.showError(messages);
            } else {
              AppUtils.showError('Failed to update profile');
            }
          }
        },
        onError: (failure) {
          AppUtils.showError(failure.message);
        },
      );

      return success;
    } finally {
      isLoading.value = false;
    }
  }

  /// Step 2: Verify OTP for the edit-profile-field flow.
  /// Calls the same edit-profile endpoint with otp included.
  Future<bool> verifyEditProfileOtp({required String otp}) async {
    isLoading.value = true;

    try {
      final api = Get.find<ApiService>();
      final user = currentUser.value;

      final fields = <String, String>{
        'name': _editFieldName ?? user?.name ?? '',
        'password': _editFieldPassword ?? '',
        'otp': otp,
      };

      final fieldType = _editFieldType ?? 'email';
      final newValue = _editFieldNewValue ?? '';

      if (fieldType == 'email') {
        fields['email'] = newValue.toLowerCase();
        fields['country_code'] = user?.countryCode ?? '';
        fields['phone_number'] = user?.phoneNumber ?? '';
      } else {
        fields['email'] = user?.email ?? '';
        fields['country_code'] = newValue.split(' ').first;
        fields['phone_number'] = newValue.split(' ').length > 1
            ? newValue.split(' ').sublist(1).join()
            : newValue;
      }

      final result = await api.postMultipart<Map<String, dynamic>>(
        ApiEndpoints.editProfile,
        fields: fields,
        filePath: _editFieldImagePath,
      );

      bool success = false;

      result.fold(
        onSuccess: (data) {
          if (data['success'] == true) {
            // Update local user
            final userData = data['data'] as Map<String, dynamic>?;
            if (userData != null) {
              final updatedUser = UserModel.fromJson(userData);
              currentUser.value = updatedUser;
            }
            success = true;
          } else {
            final messages = data['message'];
            if (messages is List && messages.isNotEmpty) {
              AppUtils.showError(messages.first.toString());
            } else if (messages is String) {
              AppUtils.showError(messages);
            } else {
              AppUtils.showError('OTP verification failed');
            }
          }
        },
        onError: (failure) {
          AppUtils.showError(failure.message);
        },
      );

      // Clear temp data on success
      if (success) {
        _editFieldType = null;
        _editFieldNewValue = null;
        _editFieldPassword = null;
        _editFieldName = null;
        _editFieldImagePath = null;
      }

      return success;
    } finally {
      isLoading.value = false;
    }
  }

  /// Resend OTP for edit-profile-field flow
  /// Re-calls requestEditProfileField with stored data
  Future<bool> resendEditProfileOtp() async {
    if (_editFieldType == null ||
        _editFieldNewValue == null ||
        _editFieldPassword == null) {
      AppUtils.showError('Session expired. Please try again.');
      return false;
    }
    return requestEditProfileField(
      fieldType: _editFieldType!,
      newValue: _editFieldNewValue!,
      password: _editFieldPassword!,
      name: _editFieldName ?? currentUser.value?.name ?? '',
      imagePath: _editFieldImagePath,
    );
  }

  /// Fetch user details from server
  /// Used on splash screen to validate session
  Future<bool> getUserDetail() async {
    final api = Get.find<ApiService>();

    final result = await api.get<Map<String, dynamic>>(ApiEndpoints.userDetail);

    bool success = false;
    result.fold(
      onSuccess: (data) {
        if (data['success'] == true) {
          final userData = data['data'] as Map<String, dynamic>?;
          if (userData != null) {
            final user = UserModel.fromJson(userData);
            currentUser.value = user;
            success = true;
          }
        }
      },
      onError: (failure) {
        // Token might be invalid, logout user
        success = false;
      },
    );

    return success;
  }

  /// Logout user and clear cache
  Future<void> logout() async {
    isLoading.value = true;

    try {
      final api = Get.find<ApiService>();
      final storage = Get.find<StorageService>();

      // Call logout API
      await api.post<Map<String, dynamic>>(ApiEndpoints.userLogout);

      // Clear cache
      await storage.logout();

      // Clear auth token
      api.clearAuthToken();

      // Update login state
      Get.find<GeneralController>().setLoggedIn(false);

      // Clear current user
      currentUser.value = null;
    } finally {
      isLoading.value = false;
    }
  }

  /// Delete user account
  /// Calls the delete API with is_driver and is_owner flags
  Future<bool> deleteAccount({
    required bool isDriver,
    required bool isOwner,
  }) async {
    isLoading.value = true;

    try {
      final api = Get.find<ApiService>();
      final storage = Get.find<StorageService>();

      // Call delete account API
      final result = await api.post<Map<String, dynamic>>(
        ApiEndpoints.deleteAccount,
        body: {
          'is_driver': isDriver ? '1' : '0',
          'is_owner': isOwner ? '1' : '0',
        },
      );

      bool success = false;
      await result.fold(
        onSuccess: (data) async {
          if (data['success'] == true) {
            success = true;
            // Clear cache
            await storage.logout();
            // Clear auth token
            api.clearAuthToken();
            // Update login state
            Get.find<GeneralController>().setLoggedIn(false);
            // Clear current user
            currentUser.value = null;
          } else {
            // Handle API error
            final messages = data['message'];
            if (messages is List && messages.isNotEmpty) {
              AppUtils.showError(messages.first.toString());
            } else if (messages is String) {
              AppUtils.showError(messages);
            } else {
              AppUtils.showError('Delete account failed');
            }
          }
        },
        onError: (failure) {
          AppUtils.showError(failure.message);
        },
      );

      return success;
    } finally {
      isLoading.value = false;
    }
  }

  /// Update user location
  Future<void> updateLocation({
    required double latitude,
    required double longitude,
    required String address,
  }) async {
    try {
      final api = Get.find<ApiService>();

      final body = {
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
        'location': address,
      };

      final result = await api.post<Map<String, dynamic>>(
        ApiEndpoints.updateLocation,
        body: body,
      );
      result.fold(
        onSuccess: (data) {
          if (data['success'] == true) {
            // Update local user model if needed
            if (currentUser.value != null) {
              currentUser.value = currentUser.value!.copyWith(
                latitude: latitude.toString(),
                longitude: longitude.toString(),
                location: address,
              );
            }
          }
        },
        onError: (failure) {
          // refined logging or silent fail for background location updates
          debugPrint('Location update failed: ${failure.message}');
        },
      );
    } catch (e) {
      debugPrint('Error updating location: $e');
    }
  }

  /// Clear all fields
  void clearFields() {
    emailController.clear();
    passwordController.clear();
    phoneController.clear();
    otpController.clear();
    nameController.clear();
    confirmPasswordController.clear();
    selectedTerms.value = false;
    selectedImage.value = null;
  }

  /// Toggle confirm password visibility
  void toggleConfirmPasswordVisibility() {
    obscureConfirmPassword.value = !obscureConfirmPassword.value;
  }

  /// Toggle terms acceptance
  void toggleTerms() {
    selectedTerms.value = !selectedTerms.value;
  }

  /// Set profile image
  void setProfileImage(XFile? image) {
    selectedImage.value = image;
  }

  /// Validate sign up form and show terms dialog
  /// All validation logic is centralized here
  void validateAndShowTermsDialog(
    BuildContext context, {
    required bool forEmail,
  }) {
    // First validate the form
    if (!(signUpFormKey.currentState?.validate() ?? false)) {
      return;
    }

    // Check if terms are accepted
    if (!selectedTerms.value) {
      AppUtils.showError('Please accept the Terms and Conditions');
      return;
    }

    Get.to(() => EmailVerificationScreen(fromSignUp: true, forEmail: forEmail));
  }
}
