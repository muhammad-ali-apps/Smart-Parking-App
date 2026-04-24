import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/custom_button.dart';
import '../../app_widgets/text_fields/custom_text_field.dart';
import '../../controllers/auth_controller.dart';
import '../constants/custom_validators.dart';
import '../constants/text_styles/app_subtitle_text.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  bool passwordVisible = true;
  bool confirmPasswordVisible = true;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final AuthController authController = Get.find<AuthController>();

  final FocusNode passwordFocus = FocusNode();
  final FocusNode confirmPasswordFocus = FocusNode();

  @override
  void dispose() {
    passwordFocus.dispose();
    confirmPasswordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarr(title: 'Reset Password'),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: DelayedDisplay(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(9),
                    const AppSubtitleText(
                      text: 'Create a new password for your account',
                    ),
                    const Gap(20),

                    // Password
                    CustomTextField(
                      controller: authController.passwordController,
                      hintText: 'Set your password',
                      keyboardType: TextInputType.text,
                      focusNode: passwordFocus,
                      fieldName: 'Password:',
                      textInputAction: TextInputAction.next,
                      onFieldSubmitted: (_) {
                        if (authController.passwordController.text.isNotEmpty) {
                          FocusScope.of(
                            context,
                          ).requestFocus(confirmPasswordFocus);
                        } else {
                          FocusScope.of(context).requestFocus(passwordFocus);
                          HapticFeedback.heavyImpact();
                        }
                      },
                      validator: (value) => CustomValidator.password(
                        authController.passwordController.text,
                      ),
                      suffixIcon: _togglePasswordIcon(
                        passwordVisible,
                        () => setState(() {
                          passwordVisible = !passwordVisible;
                        }),
                      ),
                      isObscure: passwordVisible,
                    ),
                    const Gap(14),

                    // Confirm Password
                    CustomTextField(
                      controller: authController.confirmPasswordController,
                      hintText: 'Confirm your password',
                      keyboardType: TextInputType.text,
                      focusNode: confirmPasswordFocus,
                      fieldName: 'Confirm Password:',
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) {
                        FocusScope.of(context).unfocus();
                      },
                      validator: (value) => CustomValidator.confirmPassword(
                        value,
                        authController.passwordController.text,
                      ),
                      suffixIcon: _togglePasswordIcon(
                        confirmPasswordVisible,
                        () => setState(() {
                          confirmPasswordVisible = !confirmPasswordVisible;
                        }),
                      ),
                      isObscure: confirmPasswordVisible,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 25),
        child: Obx(
          () => CustomButton(
            text: 'Save Changes',
            isLoading: authController.isLoading.value,
            onTap: () {
              if (_formKey.currentState?.validate() ?? false) {
                authController.resetPassword();
              } else {
                HapticFeedback.heavyImpact();
              }
            },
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
