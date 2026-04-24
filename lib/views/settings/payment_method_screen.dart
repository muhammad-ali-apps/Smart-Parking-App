import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../app_widgets/alert_box/custom_alert_dialog.dart';
import '../../app_widgets/custom_appbar/appbar.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/semi_bold_text.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarr(title: 'Payment Methods'),
      body: SafeArea(
        child: DelayedDisplay(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppSubtitleText(text: 'Manage your payment method'),
                  const Gap(22),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.whiteColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      children: [
                        Image.asset(SettingsIcons.stripeIcon, scale: 4),
                        const Gap(10),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SemiBoldText(text: 'Cameron Williamson'),
                              SemiBoldText(text: '•••• 1234'),
                            ],
                          ),
                        ),
                        const Gap(10),
                        ZoomTapAnimation(
                          child: GestureDetector(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return CustomAlertDialog(
                                    horizontalButtons: true,
                                    img: DialogIcons.confirmationIcon,
                                    heading: 'Confirmation',
                                    subHeading:
                                        'Are you sure you to remove stripe from Park That?',
                                    firstHorizButtonText: 'No',
                                    firstHorizButtonColor: AppColors.greyColor,
                                    firstHorizButtonTextColor:
                                        AppColors.blackColor,
                                    secondHorizButtonText: 'Yes, Remove',
                                    secondHorizButtonTextColor:
                                        AppColors.whiteColor,
                                    secondHorizButtonColor:
                                        AppColors.errorColor,
                                    secondHorizButtonOnTap: () {
                                      Get.back();
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return CustomAlertDialog(
                                            img: DialogIcons.successIcon,
                                            heading: 'Stripe Removed',
                                            subHeading:
                                                'You have successfully removed Stripe form Park That.',
                                            buttonName: 'Great',
                                            onTapped: Get.back,
                                          );
                                        },
                                      );
                                    },
                                  );
                                },
                              );
                            },
                            child: Image.asset(SettingsIcons.binIcon, scale: 4),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Gap(17),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
