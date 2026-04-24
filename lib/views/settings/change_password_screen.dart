import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/custom_button.dart';
import '../../app_widgets/text_fields/custom_text_field.dart';
import '../../controllers/settings_controller.dart';
import '../constants/custom_validators.dart';
import '../constants/text_styles/app_subtitle_text.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final SettingsController settingsController = Get.find<SettingsController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarr(title: 'Change Password'),
      body: SafeArea(
        child: Form(
          key: settingsController.changePasswordFormKey,
          child: DelayedDisplay(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const AppSubtitleText(
                      text: 'Create a new password for your account',
                    ),
                    const Gap(25),
                    Obx(
                      () => CustomTextField(
                        controller: settingsController.oldPasswordController,
                        hintText: 'Enter current password',
                        keyboardType: TextInputType.text,
                        fieldName: 'Current Password:',
                        textInputAction: TextInputAction.next,
                        validator: CustomValidator.password,
                        suffixIcon: _togglePasswordIcon(
                          settingsController.obscureOldPassword.value,
                          settingsController.toggleOldPasswordVisibility,
                        ),
                        isObscure: settingsController.obscureOldPassword.value,
                      ),
                    ),
                    const Gap(5),
                    Obx(
                      () => CustomTextField(
                        controller: settingsController.newPasswordController,
                        hintText: 'Set your new password',
                        keyboardType: TextInputType.text,
                        fieldName: 'New Password:',
                        textInputAction: TextInputAction.next,
                        validator: CustomValidator.password,
                        suffixIcon: _togglePasswordIcon(
                          settingsController.obscureNewPassword.value,
                          settingsController.toggleNewPasswordVisibility,
                        ),
                        isObscure: settingsController.obscureNewPassword.value,
                      ),
                    ),
                    const Gap(5),
                    Obx(
                      () => CustomTextField(
                        controller:
                            settingsController.confirmNewPasswordController,
                        hintText: 'Confirm your password',
                        keyboardType: TextInputType.text,
                        fieldName: 'Confirm Password:',
                        textInputAction: TextInputAction.done,
                        validator: (value) => CustomValidator.confirmPassword(
                          value,
                          settingsController.newPasswordController.text,
                        ),
                        suffixIcon: _togglePasswordIcon(
                          settingsController.obscureConfirmPassword.value,
                          settingsController.toggleConfirmPasswordVisibility,
                        ),
                        isObscure:
                            settingsController.obscureConfirmPassword.value,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30),
        child: Obx(
          () => CustomButton(
            text: 'Save Changes',
            isLoading: settingsController.isLoading.value,
            onTap: settingsController.changePassword,
          ),
        ),
      ),
    );
  }

  Widget _togglePasswordIcon(bool isVisible, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: GestureDetector(
        onTap: onTap,
        child: Icon(
          isVisible ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
          color: const Color(0xffa2a2a2),
          size: 22,
        ),
      ),
    );
  }
}
