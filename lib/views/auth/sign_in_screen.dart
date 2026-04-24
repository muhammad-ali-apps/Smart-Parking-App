import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/custom_button.dart';
import '../../app_widgets/custom_phone_field.dart';
import '../../app_widgets/text_fields/custom_text_field.dart';
import '../../controllers/auth_controller.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/custom_validators.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/medium_text.dart';
import '../constants/text_styles/semi_bold_text.dart';
import '../intro_screens/on_boarding_screen.dart';
import 'forgot_password_condition.dart';
import 'sign_up_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key, this.forEmail = true});
  final bool forEmail;

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  bool passwordVisible = true;

  // Toggle between Email and Phone
  late bool forEmail;

  // Get AuthController
  final AuthController authController = Get.find<AuthController>();

  final FocusNode emailFocus = FocusNode();
  final FocusNode phoneFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    // Start with Email field visible
    forEmail = widget.forEmail;
  }

  @override
  void dispose() {
    emailFocus.dispose();
    phoneFocus.dispose();
    passwordFocus.dispose();
    super.dispose();
  }

  void _toggleEmailPhone() {
    setState(() {
      forEmail = !forEmail;

      authController.emailController.clear();
      authController.phoneController.clear();

      // Optional: remove keyboard focus
      FocusScope.of(context).unfocus();
    });
  }

  void _handleLogin() {
    if (!(authController.loginFormKey.currentState?.validate() ?? false)) {
      HapticFeedback.heavyImpact();
      return;
    }

    if (forEmail) {
      authController.loginWithEmail();
    } else {
      authController.loginWithPhone();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarr(
        title: 'Sign In',
        onTap: () {
          Get.offAll(OnBoardingScreen.new);
        },
      ),
      body: SafeArea(
        child: Form(
          key: authController.loginFormKey,
          child: DelayedDisplay(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Gap(9),
                    const AppSubtitleText(text: 'Welcome back'),
                    const Gap(20),

                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      switchInCurve: Curves.easeIn,
                      switchOutCurve: Curves.easeOut,
                      child: forEmail
                          ? CustomTextField(
                              key: const ValueKey('emailField'),
                              fieldName: 'Email Address:',
                              hintText: 'Enter your email address',
                              controller: authController.emailController,
                              keyboardType: TextInputType.emailAddress,
                              textCapitalization: TextCapitalization.none,
                              focusNode: emailFocus,
                              textInputAction: TextInputAction.next,
                              onFieldSubmitted: (_) {
                                FocusScope.of(
                                  context,
                                ).requestFocus(passwordFocus);
                              },
                              validator: CustomValidator.email,
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const DelayedDisplay(
                                  child: SemiBoldText(
                                    text: 'Phone Number:',
                                    fontSize: 15,
                                    color: AppColors.blackColor,
                                  ),
                                ),
                                const Gap(7),
                                CountryCodePicker(
                                  key: const ValueKey('phoneField'),
                                  phoneController:
                                      authController.phoneController,
                                  focusNode: phoneFocus,
                                  onCountryChanged: (dialCode) {
                                    authController.selectedCountryCode.value =
                                        dialCode;
                                  },
                                ),
                              ],
                            ),
                    ),
                    const Gap(10),

                    // Password
                    CustomTextField(
                      controller: authController.passwordController,
                      hintText: 'Enter your password',
                      keyboardType: TextInputType.text,
                      focusNode: passwordFocus,
                      fieldName: 'Password:',
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _handleLogin(),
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
                    const Gap(10),

                    Align(
                      alignment: Alignment.centerRight,
                      child: ZoomTapAnimation(
                        child: GestureDetector(
                          onTap: () =>
                              Get.to(ForgotPasswordConditionScreen.new),
                          child: SemiBoldText(
                            text: 'Forgot Password?',
                            fontSize: 14,
                            color: AppColors.secondaryColor,
                          ),
                        ),
                      ),
                    ),

                    const Gap(60),

                    Obx(
                      () => CustomButton(
                        text: 'Sign In',
                        isLoading: authController.isLoading.value,
                        onTap: _handleLogin,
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
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Toggle button
            CustomButton(
              prefixIcon: forEmail ? AuthIcons.phoneIcon : AuthIcons.emailIcon,
              text: forEmail
                  ? 'Sign In With Phone Number'
                  : 'Sign In With Email Address',
              onTap: _toggleEmailPhone,
              buttonColor: AppColors.whiteColor,
              textSize: 15,
              textColor: AppColors.secondaryColor,
              border: Border.all(color: AppColors.secondaryColor),
            ),

            const Gap(20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const MediumText(text: "Don't have an account? ", fontSize: 14),
                ZoomTapAnimation(
                  child: GestureDetector(
                    onTap: () => Get.off(SignUpScreen.new),
                    child: MediumText(
                      text: 'Sign Up',
                      fontSize: 14,
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ],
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
