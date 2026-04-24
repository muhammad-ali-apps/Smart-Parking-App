import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../app_widgets/avatar_placeholder.dart';
import '../../controllers/auth_controller.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/bold_text.dart';
import '../locations/add_location.dart';
import 'change_password_screen.dart';
import 'edit_personal_info_screen.dart';
import 'payment_method_screen.dart';
import 'terms_and_conditions_screen.dart';
import 'widgets/delete_account_bottomsheet.dart';
import 'widgets/logout_bottomsheet.dart';
import 'widgets/settings_button.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(10),
              const BoldText(text: 'Settings', fontSize: 22),
              const Gap(15),
              _userProfile(),
              const Gap(20),
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SettingsButton(
                        icon: SettingsIcons.becomeOwnerIcon,
                        text: 'Become Parking Owner',
                        textColor: AppColors.whiteColor,
                        buttonColor: AppColors.secondaryColor,
                        arrowColor: AppColors.whiteColor,
                        onTap: () {
                          Get.to(
                            () => const AddLocationScreen(
                              forAddLocation: true,
                              fromCustomerSide: true,
                            ),
                          );
                        },
                      ),
                      const Gap(10),
                      SettingsButton(
                        icon: SettingsIcons.editIcon,
                        text: 'Edit Personal Info',
                        onTap: () => Get.to(EditPersonalInfoScreen.new),
                      ),
                      const Gap(10),
                      SettingsButton(
                        icon: SettingsIcons.paymentIcon,
                        text: 'Payment Methods',
                        onTap: () => Get.to(PaymentMethodScreen.new),
                      ),
                      const Gap(10),
                      SettingsButton(
                        icon: SettingsIcons.lockIcon,
                        text: 'Change Password',
                        onTap: () => Get.to(ChangePasswordScreen.new),
                      ),
                      const Gap(10),
                      SettingsButton(
                        icon: SettingsIcons.termsIcon,
                        text: 'Terms & Conditions',
                        onTap: () => Get.to(TermsAndConditionsScreen.new),
                      ),
                      const Gap(10),
                      SettingsButton(
                        icon: SettingsIcons.logoutIcon,
                        text: 'Log Out',
                        onTap: () {
                          showModalBottomSheet(
                            backgroundColor: Colors.transparent,
                            context: context,
                            builder: (context) {
                              return const LogOutBottomSheet();
                            },
                          );
                        },
                      ),
                      const Gap(10),
                      SettingsButton(
                        icon: SettingsIcons.deleteIcon,
                        text: 'Delete Account',
                        textColor: AppColors.errorColor,
                        onTap: () {
                          showModalBottomSheet(
                            backgroundColor: Colors.transparent,
                            context: context,
                            builder: (context) {
                              return const DeleteAccountBottomSheet();
                            },
                          );
                        },
                      ),
                      const Gap(25),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _userProfile() {
    final authController = Get.find<AuthController>();

    return Obx(() {
      final user = authController.currentUser.value;
      final name = user?.name ?? 'User';
      final profileImage = user?.profileImage;

      // Show email or phone based on sign up type
      String contactInfo = '';
      if (user?.email != null && user!.email!.isNotEmpty) {
        contactInfo = user.email!;
      } else if (user?.phoneNumber != null && user!.phoneNumber!.isNotEmpty) {
        contactInfo = '${user.countryCode ?? ''} ${user.phoneNumber}';
      }

      return Center(
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(200),
              child: profileImage != null && profileImage.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: profileImage,
                      width: 80,
                      height: 80,
                      fit: BoxFit.cover,
                      placeholder: (context, url) =>
                          const AvatarPlaceholder(size: 80),
                      errorWidget: (context, url, error) =>
                          const AvatarPlaceholder(size: 80),
                    )
                  : const AvatarPlaceholder(size: 80),
            ),
            const Gap(10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BoldText(text: name, maxLines: 2, height: 1, fontSize: 19),
                  if (contactInfo.isNotEmpty) ...[
                    const Gap(4),
                    AppSubtitleText(
                      text: contactInfo,
                      color: AppColors.blackColor.withValues(alpha: 0.6),
                      fontSize: 13,
                      maxLines: 2,
                      height: 1.1,
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
