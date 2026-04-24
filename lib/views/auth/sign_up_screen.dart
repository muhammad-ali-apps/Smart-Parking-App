import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/custom_button.dart';
import '../../app_widgets/custom_phone_field.dart';
import '../../app_widgets/text_fields/custom_text_field.dart';
import '../../app_widgets/text_fields/google_places_text_field.dart';
import '../../app_widgets/user_profile_picker.dart';
import '../../controllers/auth_controller.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/custom_validators.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/medium_text.dart';
import '../constants/text_styles/semi_bold_text.dart';
import '../intro_screens/on_boarding_screen.dart';
import 'sign_in_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key, this.forEmail = true});
  final bool forEmail;

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  // Get AuthController instance
  final AuthController authController = Get.find<AuthController>();

  // Toggle between Email and Phone
  late bool forEmail;

  final FocusNode nameFocus = FocusNode();
  final FocusNode emailFocus = FocusNode();
  final FocusNode phoneFocus = FocusNode();
  final FocusNode addressFocus = FocusNode();
  final FocusNode passwordFocus = FocusNode();
  final FocusNode confirmPasswordFocus = FocusNode();

  @override
  void initState() {
    super.initState();
    // Start with Email field visible
    forEmail = widget.forEmail;
  }

  @override
  void dispose() {
    nameFocus.dispose();
    emailFocus.dispose();
    phoneFocus.dispose();
    addressFocus.dispose();
    passwordFocus.dispose();
    confirmPasswordFocus.dispose();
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarr(
        title: 'Sign Up',
        onTap: () {
          Get.offAll(OnBoardingScreen.new);
        },
      ),
      body: SafeArea(
        child: Form(
          key: authController.signUpFormKey,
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
                      text: 'Enter the following details to sign up',
                    ),
                    const Gap(20),

                    // Profile image
                    const ProfilePicker(),
                    const Gap(17),

                    // Full Name
                    CustomTextField(
                      controller: authController.nameController,
                      fieldName: 'Full Name:',
                      hintText: 'Enter your name',
                      focusNode: nameFocus,
                      textInputAction: TextInputAction.next,
                      textCapitalization: TextCapitalization.words,
                      validator: CustomValidator.fullName,
                      onFieldSubmitted: (_) {
                        // move focus depending on mode
                        FocusScope.of(
                          context,
                        ).requestFocus(forEmail ? emailFocus : phoneFocus);
                      },
                    ),
                    const Gap(14),

                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      switchInCurve: Curves.easeIn,
                      switchOutCurve: Curves.easeOut,
                      child: forEmail
                          ? CustomTextField(
                              key: const ValueKey('emailField'),
                              fieldName: 'Email Address:',
                              hintText: 'Enter your email address',
                              keyboardType: TextInputType.emailAddress,
                              textCapitalization: TextCapitalization.none,
                              controller: authController.emailController,
                              focusNode: emailFocus,
                              textInputAction: TextInputAction.next,
                              onFieldSubmitted: (_) {
                                FocusScope.of(
                                  context,
                                ).requestFocus(addressFocus);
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
                                  textInputAction: TextInputAction.next,
                                  onFieldSubmitted: (_) {
                                    FocusScope.of(
                                      context,
                                    ).requestFocus(addressFocus);
                                  },
                                ),
                              ],
                            ),
                    ),
                    const Gap(14),

                    // Address
                    GooglePlacesTextField(
                      key: authController.addressFieldKey,
                      fieldName: 'Address:',
                      hintText: 'Enter your address',
                      controller: authController.addressController,
                      focusNode: addressFocus,
                      onPlaceSelected: authController.onAddressSelected,
                      validator: CustomValidator.address,
                      textInputAction: TextInputAction.next,
                      onFieldSubmitted: (_) {
                        FocusScope.of(context).requestFocus(passwordFocus);
                      },
                    ),
                    const Gap(14),

                    // Password
                    Obx(
                      () => CustomTextField(
                        controller: authController.passwordController,
                        hintText: 'Set your password',
                        keyboardType: TextInputType.text,
                        focusNode: passwordFocus,
                        fieldName: 'Password:',
                        textInputAction: TextInputAction.next,
                        onFieldSubmitted: (_) {
                          if (authController
                              .passwordController
                              .text
                              .isNotEmpty) {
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
                          authController.obscurePassword.value,
                          authController.togglePasswordVisibility,
                        ),
                        isObscure: authController.obscurePassword.value,
                      ),
                    ),
                    const Gap(14),

                    // Confirm Password
                    Obx(
                      () => CustomTextField(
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
                          authController.obscureConfirmPassword.value,
                          authController.toggleConfirmPasswordVisibility,
                        ),
                        isObscure: authController.obscureConfirmPassword.value,
                      ),
                    ),

                    const Gap(17),
                    _termsCheckbox(),
                    const Gap(25),

                    // Main Sign Up button
                    Obx(
                      () => CustomButton(
                        text: 'Sign Up',
                        isLoading: authController.isLoading.value,
                        onTap: () {
                          authController.registerWithEmail(forEmail: forEmail);
                        },
                      ),
                    ),

                    const Gap(17),

                    // Toggle button
                    CustomButton(
                      prefixIcon: forEmail
                          ? AuthIcons.phoneIcon
                          : AuthIcons.emailIcon,
                      text: forEmail
                          ? 'Sign Up With Phone number'
                          : 'Sign Up With Email Address',
                      textSize: 15,
                      onTap: _toggleEmailPhone,
                      buttonColor: AppColors.whiteColor,
                      textColor: AppColors.secondaryColor,
                      border: Border.all(color: AppColors.secondaryColor),
                    ),

                    const Gap(25),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const MediumText(
                          text: 'Already have an account? ',
                          fontSize: 14,
                        ),
                        ZoomTapAnimation(
                          child: GestureDetector(
                            onTap: () => Get.off(SignInScreen.new),
                            child: MediumText(
                              text: 'Sign In',
                              fontSize: 14,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const Gap(22),
                  ],
                ),
              ),
            ),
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

  Widget _termsCheckbox() {
    return Obx(
      () => Row(
        children: [
          GestureDetector(
            onTap: authController.toggleTerms,
            child: Container(
              width: 25,
              height: 25,
              decoration: BoxDecoration(
                color: authController.selectedTerms.value
                    ? AppColors.secondaryColor
                    : AppColors.whiteColor,
                borderRadius: BorderRadius.circular(7),
                border: authController.selectedTerms.value
                    ? null
                    : Border.all(
                        color: const Color(0xff2A2929).withValues(alpha: 0.5),
                        width: 2,
                      ),
              ),
              child: authController.selectedTerms.value
                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                  : null,
            ),
          ),
          const Gap(5),
          Expanded(
            child: RichText(
              maxLines: 2,
              text: TextSpan(
                children: [
                  TextSpan(
                    recognizer: TapGestureRecognizer()
                      ..onTap = authController.toggleTerms,
                    text: 'Agree to the ',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xff6A6B6B),
                      fontFamily: 'medium',
                    ),
                  ),
                  TextSpan(
                    text: 'Terms and Conditions',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.secondaryColor,
                      fontFamily: 'semi-bold',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
