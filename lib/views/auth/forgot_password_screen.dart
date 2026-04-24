import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/custom_button.dart';
import '../../app_widgets/custom_phone_field.dart';
import '../../app_widgets/text_fields/custom_text_field.dart';
import '../../controllers/auth_controller.dart';
import '../constants/custom_validators.dart';
import '../constants/text_styles/app_subtitle_text.dart';

class ForgotPasswordScreen extends StatelessWidget {
  ForgotPasswordScreen({super.key, this.forEmail = true});
  final bool forEmail;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final AuthController authController = Get.find<AuthController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarr(title: 'Forgot Password'),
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
                    AppSubtitleText(
                      text: forEmail
                          ? 'Enter your email address to get verification code to reset password'
                          : 'Enter your phone number to get verification code to reset password',
                    ),
                    const Gap(50),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      switchInCurve: Curves.easeIn,
                      switchOutCurve: Curves.easeOut,
                      child: forEmail
                          ? CustomTextField(
                              key: const ValueKey('emailField'),
                              hintText: 'Enter your email address',
                              controller: authController.emailController,
                              keyboardType: TextInputType.emailAddress,
                              textCapitalization: TextCapitalization.none,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) {
                                FocusScope.of(context).unfocus();
                              },
                              validator: CustomValidator.email,
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CountryCodePicker(
                                  key: const ValueKey('phoneField'),
                                  phoneController:
                                      authController.phoneController,
                                  onCountryChanged: (dialCode) {
                                    authController.selectedCountryCode.value =
                                        dialCode;
                                  },
                                ),
                              ],
                            ),
                    ),
                    const Gap(100),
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
            text: 'Send Code',
            isLoading: authController.isLoading.value,
            onTap: () {
              if (_formKey.currentState?.validate() ?? false) {
                authController.forgotPassword(forEmail: forEmail);
              }
            },
          ),
        ),
      ),
    );
  }
}
