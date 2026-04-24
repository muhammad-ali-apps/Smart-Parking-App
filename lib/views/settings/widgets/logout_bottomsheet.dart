import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../../app_widgets/custom_divider.dart';
import '../../../controllers/auth_controller.dart';
import '../../auth/sign_in_screen.dart';
import '../../constants/app_colors.dart';
import '../../constants/text_styles/app_subtitle_text.dart';
import '../../constants/text_styles/bold_text.dart';
import '../../constants/text_styles/semi_bold_text.dart';

class LogOutBottomSheet extends StatefulWidget {
  const LogOutBottomSheet({super.key});

  @override
  State<LogOutBottomSheet> createState() => _LogOutBottomSheetState();
}

class _LogOutBottomSheetState extends State<LogOutBottomSheet> {
  bool isLoading = false;

  Future<void> _handleLogout() async {
    setState(() {
      isLoading = true;
    });

    try {
      final authController = Get.find<AuthController>();
      await authController.logout();

      // Navigate to sign in screen
      await Get.offAll(() => const SignInScreen());
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 1, sigmaY: 1),
      child: Container(
        width: 100.w,
        height: 250,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(25.0),
            topRight: Radius.circular(25.0),
          ),
          color: AppColors.whiteColor,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 50,
                height: 4,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: AppColors.blackColor.withValues(alpha: 0.2),
                ),
              ),
              const SizedBox(height: 15),
              const BoldText(
                text: 'Log out',
                fontSize: 22,
                color: AppColors.blackColor,
              ),
              const SizedBox(height: 7),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: CustomDivider(
                  color: AppColors.blackColor.withValues(alpha: 0.15),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: 75.w,
                child: AppSubtitleText(
                  text: 'Are you sure you want to log out from your account?',
                  textAlign: TextAlign.center,
                  color: AppColors.blackColor.withValues(alpha: 0.5),
                  fontSize: 16,
                  height: 1.3,
                ),
              ),
              const Gap(13),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(
                  bottom: 20.0,
                  left: 20,
                  right: 20,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: ZoomTapAnimation(
                        onTap: isLoading ? null : Get.back,
                        child: Container(
                          height: 55,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: const Color(0xffEFEFEF),
                          ),
                          child: const Center(
                            child: SemiBoldText(
                              text: 'No',
                              color: AppColors.blackColor,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ZoomTapAnimation(
                        onTap: isLoading ? null : _handleLogout,
                        child: Container(
                          height: 55,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: isLoading
                                ? AppColors.primaryColor.withValues(alpha: 0.7)
                                : AppColors.primaryColor,
                          ),
                          child: Center(
                            child: isLoading
                                ? SizedBox(
                                    height: 24,
                                    width: 24,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2.5,
                                      color: AppColors.whiteColor,
                                    ),
                                  )
                                : SemiBoldText(
                                    text: 'Yes, Log out',
                                    color: AppColors.whiteColor,
                                    fontSize: 16,
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
