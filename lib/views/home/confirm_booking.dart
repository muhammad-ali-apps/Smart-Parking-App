import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../app_widgets/alert_box/custom_alert_dialog.dart';
import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/custom_bottom_nav_bar.dart';
import '../../app_widgets/custom_button.dart';
import '../../app_widgets/custom_buttons/custom_multipurpose_container.dart';
import '../../app_widgets/custom_column.dart';
import '../../app_widgets/custom_divider.dart';
import '../constants/app_icons.dart';
import '../constants/global_vars.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/semi_bold_text.dart';

class ConfirmBooking extends StatefulWidget {
  const ConfirmBooking({super.key});

  @override
  State<ConfirmBooking> createState() => _ConfirmBookingState();
}

class _ConfirmBookingState extends State<ConfirmBooking> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarr(
        title: GlobalVariables.isFastParking ? 'Fast Parking' : 'Book Parking',
      ),
      body: CustomColumn(
        children: [
          const AppSubtitleText(
            text: 'Enter the following details to book parking',
          ),
          const Gap(20),
          CustomMultipurposeContainer(
            borderRad: 20,
            needBorder: true,
            bgColor: Colors.white,
            child: bookingConfirmCard(
              location: 'Downtown Garage',
              date: 'Dec 4, 2025',
              time: '2:00 PM - 5:00 PM',
              duration: '3 Hours',
              vehicleModel: 'Toyota Camry, White',
              vehicleReg: '123456',
              paymentMethod: 'Stripe',
              promoDiscount: '\$4.00',
              total: '\$20.00',
            ),
          ),
        ],
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        child: CustomButton(
          text: 'Confirm & Pay',
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return CustomAlertDialog(
                  img: DialogIcons.successIcon,
                  heading: 'Booking Confirmed!',
                  buttonName: 'Great',
                  subHeading:
                      'Congratulations! Your parking space has been reserved successfully.',
                  onTapped: () {
                    Get.back();
                    Get.offAll(CustomBottomNavBar.new);
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }

  Widget bookingConfirmCard({
    required String location,
    required String date,
    required String time,
    required String duration,
    required String vehicleModel,
    required String vehicleReg,
    required String paymentMethod,
    required String promoDiscount,
    required String total,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: SemiBoldText(text: 'Confirm Your Booking', fontSize: 17),
          ),

          const SizedBox(height: 25),

          bookingRow('Location', location),
          bookingRow('Date', date),
          bookingRow('Time', time),
          bookingRow('Duration', duration),
          bookingRow('Vehicle Model', vehicleModel),
          bookingRow('Vehicle Reg. Number', vehicleReg),
          bookingRow('Payment Method', paymentMethod),
          bookingRow('Promo Code Discount', promoDiscount),

          const SizedBox(height: 6),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SemiBoldText(text: 'Total', fontSize: 16),
              SemiBoldText(text: total, fontSize: 20),
            ],
          ),
        ],
      ),
    );
  }

  Widget bookingRow(String label, String value) {
    return DelayedDisplay(
      slidingBeginOffset: const Offset(-1, 0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              AppSubtitleText(text: label, color: Colors.black, fontSize: 14),
              const SizedBox(width: 12),
              Expanded(
                child: SemiBoldText(
                  text: value,
                  textAlign: TextAlign.right,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const CustomDivider(),
        ],
      ),
    );
  }
}
