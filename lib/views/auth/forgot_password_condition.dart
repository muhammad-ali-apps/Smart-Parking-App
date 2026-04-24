import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../../app_widgets/custom_app_bar.dart';
import '../../../app_widgets/custom_button.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/semi_bold_text.dart';
import 'forgot_password_screen.dart';

class ForgotPasswordConditionScreen extends StatefulWidget {
  const ForgotPasswordConditionScreen({super.key});

  @override
  State<ForgotPasswordConditionScreen> createState() =>
      _ForgotPasswordConditionScreenState();
}

class _ForgotPasswordConditionScreenState
    extends State<ForgotPasswordConditionScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  bool forEmail = false;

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
                    const AppSubtitleText(
                      text:
                          'Choose from one of the following option where you want to send code to reset your password',
                      fontSize: 14,
                    ),
                    const Gap(40),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          forEmail = false;
                        });
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 15,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColors.blackColor.withValues(alpha: 0.1),
                          ),
                        ),
                        child: Row(
                          children: [
                            Image.asset(AuthIcons.phoneIcon, scale: 3.5),
                            const Gap(15),
                            const SemiBoldText(text: 'Send on Phone Number'),
                            const Spacer(),
                            Container(
                              width: 25,
                              height: 25,
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor,
                                border: Border.all(
                                  color: !forEmail
                                      ? AppColors.primaryColor
                                      : AppColors.blackColor.withValues(
                                          alpha: 0.1,
                                        ),
                                  width: 1.2,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: !forEmail
                                      ? AppColors.primaryColor
                                      : AppColors.blackColor.withValues(
                                          alpha: 0.1,
                                        ),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Gap(17),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          forEmail = true;
                        });
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 15,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.whiteColor,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: AppColors.blackColor.withValues(alpha: 0.1),
                          ),
                        ),
                        child: Row(
                          children: [
                            Image.asset(AuthIcons.emailIcon, scale: 3.5),
                            const Gap(15),
                            const SemiBoldText(text: 'Send on Email Address'),
                            const Spacer(),
                            Container(
                              width: 25,
                              height: 25,
                              padding: const EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                color: AppColors.whiteColor,
                                border: Border.all(
                                  color: forEmail
                                      ? AppColors.primaryColor
                                      : AppColors.blackColor.withValues(
                                          alpha: 0.1,
                                        ),
                                  width: 1.2,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: forEmail
                                      ? AppColors.primaryColor
                                      : AppColors.blackColor.withValues(
                                          alpha: 0.1,
                                        ),
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                          ],
                        ),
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
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 25),
        child: CustomButton(
          text: 'Next',
          onTap: () => Get.to(() => ForgotPasswordScreen(forEmail: forEmail)),
        ),
      ),
    );
  }
}
