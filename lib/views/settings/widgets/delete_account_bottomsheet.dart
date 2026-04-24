import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../../app_widgets/custom_divider.dart';
import '../../../controllers/auth_controller.dart';
import '../../constants/app_colors.dart';
import '../../constants/app_icons.dart';
import '../../constants/text_styles/app_subtitle_text.dart';
import '../../constants/text_styles/semi_bold_text.dart';
import '../../intro_screens/on_boarding_screen.dart';
import 'switch_to_host_button.dart';

class DeleteAccountBottomSheet extends StatefulWidget {
  const DeleteAccountBottomSheet({super.key});

  @override
  State<DeleteAccountBottomSheet> createState() =>
      _DeleteAccountBottomSheetState();
}

class _DeleteAccountBottomSheetState extends State<DeleteAccountBottomSheet> {
  bool _deleteDriver = true;
  bool _deleteOwner = false;
  bool isLoading = false;

  Future<void> _handleDeleteAccount() async {
    setState(() {
      isLoading = true;
    });

    try {
      final authController = Get.find<AuthController>();
      final success = await authController.deleteAccount(
        isDriver: _deleteDriver,
        isOwner: _deleteOwner,
      );

      if (success) {
        // Navigate to onboarding screen
        await Get.offAll(() => const OnBoardingScreen());
      }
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
            mainAxisSize: MainAxisSize.min,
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
              const SemiBoldText(
                text: 'Delete Account',
                fontSize: 22,
                color: AppColors.errorColor,
              ),
              const SizedBox(height: 7),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: CustomDivider(
                  color: AppColors.blackColor.withValues(alpha: 0.15),
                ),
              ),
              const Gap(12),
              SizedBox(
                width: 80.w,
                child: AppSubtitleText(
                  text:
                      'Choose the account to delete. selected account will be deleted permanently.',
                  textAlign: TextAlign.center,
                  color: AppColors.blackColor.withValues(alpha: 0.5),
                  fontSize: 14,
                  maxLines: 3,
                  height: 1.3,
                ),
              ),

              const Gap(20),
              Padding(
                padding: const EdgeInsets.only(
                  bottom: 10.0,
                  left: 20,
                  right: 20,
                ),
                child: SwitchToHostButton(
                  icon: SettingsIcons.driverAccountIcon,
                  text: 'Driver Account',
                  value: _deleteDriver,
                  onToggle: (_) {
                    if (!isLoading) {
                      setState(() {
                        _deleteDriver = true;
                        _deleteOwner = false;
                      });
                    }
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  bottom: 20.0,
                  left: 20,
                  right: 20,
                ),
                child: SwitchToHostButton(
                  icon: SettingsIcons.parkingOwnerIcon,
                  text: 'Parking Owner Account',
                  value: _deleteOwner,
                  onToggle: (_) {
                    if (!isLoading) {
                      setState(() {
                        _deleteDriver = false;
                        _deleteOwner = true;
                      });
                    }
                  },
                ),
              ),

              const Gap(20),
              // Action buttons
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
                        onTap: isLoading ? null : _handleDeleteAccount,
                        child: Container(
                          height: 55,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(30),
                            color: isLoading
                                ? AppColors.errorColor.withValues(alpha: 0.7)
                                : AppColors.errorColor,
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
                                    text: 'Yes, Delete',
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
