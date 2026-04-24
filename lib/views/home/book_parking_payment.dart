import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/custom_buttons/custom_multipurpose_container.dart';
import '../../app_widgets/custom_column.dart';
import '../../app_widgets/text_fields/custom_text_field.dart';
import '../constants/appButtons/app_button.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/global_vars.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/medium_text.dart';
import '../constants/text_styles/semi_bold_text.dart';
import 'confirm_booking.dart';

class BookParkingPayment extends StatefulWidget {
  const BookParkingPayment({super.key});

  @override
  State<BookParkingPayment> createState() => _BookParkingPaymentState();
}

class _BookParkingPaymentState extends State<BookParkingPayment> {
  bool paymentMethodAdded = false;
  bool promoCodeApplied = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarr(
        title: GlobalVariables.isFastParking ? 'Fast Parking' : 'Book Parking',
      ),
      body: DelayedDisplay(
        slidingBeginOffset: const Offset(0, 0),
        child: CustomColumn(
          children: [
            const AppSubtitleText(
              text: 'Enter the following details to book parking',
            ),
            const Gap(20),
            const SemiBoldText(text: 'Payment Methods:'),
            const Gap(8),
            GestureDetector(
              onTap: () {
                setState(() {
                  paymentMethodAdded = !paymentMethodAdded;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 1000),
                curve: Curves.easeInOut,
                child: CustomMultipurposeContainer(
                  bgColor: Colors.white,
                  needBorder: true,
                  borderRad: paymentMethodAdded ? 20 : 35,
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Image.asset(AppIcons.stripeIcon, scale: 4),
                        const Gap(20),
                        paymentMethodAdded
                            ? const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SemiBoldText(text: 'Cameron Williamson'),
                                    AppSubtitleText(
                                      text: '•••• 1234',
                                      fontSize: 15,
                                    ),
                                  ],
                                ),
                              )
                            : Container(),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            spacing(),
            const SemiBoldText(text: 'Promo Code:'),
            const Gap(8),
            Row(
              children: [
                const Expanded(
                  child: CustomTextField(
                    hintText: 'Enter Code',
                    textCapitalization: TextCapitalization.characters,
                    verticalContentPadding: 16,
                  ),
                ),
                const Gap(6),
                CustomButton(
                  height: 52,
                  onTap: () {
                    HapticFeedback.heavyImpact();
                    setState(() {
                      promoCodeApplied = !promoCodeApplied;
                    });
                  },
                  width: 32.w,
                  text: promoCodeApplied ? 'Applied' : 'Apply',
                  buttonColor: AppColors.secondaryColor,
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SizedBox(
          height: promoCodeApplied ? 22.h : 20.h,
          child: Column(
            children: [
              estimatedCost(),
              const Gap(17),

              CustomButton(
                text: 'Continue',
                onTap: () {
                  Get.to(ConfirmBooking.new);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget estimatedCost() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 1000),
      child: CustomMultipurposeContainer(
        bgColor: AppColors.secondaryColor,
        borderRad: 18,
        child: Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MediumText(
                      text: 'Estimated Cost',
                      fontSize: 16,
                      color: AppColors.whiteColor,
                    ),
                    const Gap(3),
                    const AppSubtitleText(
                      text: '3 hour x \$8/hour',
                      fontSize: 14,
                      color: Colors.white38,
                    ),
                    promoCodeApplied
                        ? const AppSubtitleText(
                            text: '- \$4 discount',
                            fontSize: 14,
                            color: Colors.white60,
                          )
                        : Container(),
                  ],
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: 20.w,
              child: SemiBoldText(
                text: promoCodeApplied
                    ? ''
                          '\$20'
                    : '\$24',
                fontSize: 30,
                color: AppColors.primaryColor,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget spacing() {
    return const Gap(15);
  }
}
