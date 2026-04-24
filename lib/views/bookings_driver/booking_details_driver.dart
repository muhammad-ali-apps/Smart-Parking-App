import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../app_widgets/alert_box/custom_alert_dialog.dart';
import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/custom_bottom_nav_bar.dart';
import '../../app_widgets/custom_button.dart';
import '../../app_widgets/custom_buttons/custom_multipurpose_container.dart';
import '../../app_widgets/custom_column.dart';
import '../../app_widgets/custom_divider.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/bold_text.dart';
import '../constants/text_styles/medium_text.dart';
import '../constants/text_styles/semi_bold_text.dart';
import '../home/fast_parking/fast_parking.dart';
import '../home/parking_location.dart';

class BookingDetailsDriver extends StatefulWidget {
  const BookingDetailsDriver({
    super.key,
    this.forUpcomingBookings,
    this.forCompleted,
    this.forCancelled,
    this.forDriverSide,
    this.isCancelledFromDriverSide,
  });

  final bool? forUpcomingBookings;
  final bool? forCompleted;
  final bool? forCancelled;
  final bool? forDriverSide;
  final bool? isCancelledFromDriverSide;

  @override
  State<BookingDetailsDriver> createState() => _BookingDetailsDriverState();
}

class _BookingDetailsDriverState extends State<BookingDetailsDriver> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarr(title: 'Booking Details'),
      body: CustomColumn(
        children: [
          widget.forCompleted == true || widget.forCancelled == true
              ? Container()
              : Column(
                  children: [
                    CustomMultipurposeContainer(
                      bgColor: const Color(0xffEFF9F9),
                      borderRad: 20,
                      needBorder: true,
                      borderThickness: 1.5,
                      borderColor: AppColors.primaryColor,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 18.0),
                        child: widget.forUpcomingBookings == true
                            ? const SemiBoldText(
                                text: 'This spot is reserved',
                                fontSize: 20,
                              )
                            : Column(
                                children: [
                                  SemiBoldText(
                                    text: 'Booking Active',
                                    fontSize: 20,
                                    color: AppColors.secondaryColor,
                                  ),
                                  const Gap(3),
                                  const AppSubtitleText(
                                    text: 'This spot is reserved',
                                  ),
                                ],
                              ),
                      ),
                    ),
                    const Gap(20),
                    CustomMultipurposeContainer(
                      bgColor: Colors.white,
                      borderRad: 20,
                      needBorder: true,
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(AppIcons.timerIcon, scale: 4),
                                const Gap(6),
                                MediumText(
                                  text: widget.forUpcomingBookings == true
                                      ? 'Time Remaining'
                                      : 'Time Remaining From Exit',
                                  fontSize: 16,
                                  color: Colors.black87,
                                ),
                              ],
                            ),
                            const Gap(6),
                            // Countdown Timer Display
                            TweenAnimationBuilder<Duration>(
                              duration: const Duration(
                                hours: 2,
                                minutes: 45,
                                seconds: 30,
                              ),
                              tween: Tween(
                                begin: const Duration(
                                  hours: 2,
                                  minutes: 45,
                                  seconds: 30,
                                ),
                                end: Duration.zero,
                              ),
                              builder:
                                  (
                                    BuildContext context,
                                    Duration value,
                                    Widget? child,
                                  ) {
                                    final hours = value.inHours
                                        .toString()
                                        .padLeft(2, '0');
                                    final minutes = (value.inMinutes % 60)
                                        .toString()
                                        .padLeft(2, '0');
                                    final seconds = (value.inSeconds % 60)
                                        .toString()
                                        .padLeft(2, '0');
                                    return BoldText(
                                      text: '$hours:$minutes:$seconds',
                                      fontSize: 45,
                                      color: AppColors.secondaryColor,
                                    );
                                  },
                            ),
                            const Gap(10),
                            const AppSubtitleText(
                              text:
                                  'Ends at 5:00 PM. after that booking will automatically be marked as completed.',
                              fontSize: 14,
                              color: Colors.black54,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
          const Gap(16),
          if (widget.forDriverSide == true)
            GestureDetector(
              child: CustomMultipurposeContainer(
                needBorder: true,
                borderRad: 20,
                bgColor: Colors.white,

                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SemiBoldText(text: 'Driver Details', fontSize: 18),
                      const Gap(8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Image.asset(
                            'assets/app_icons/user-image.png',
                            scale: 3.6,
                          ),
                          const Gap(9),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                SemiBoldText(
                                  text: 'Cameron Williamson',
                                  fontSize: 18,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const Gap(10),

                      const CustomMultipurposeContainer(
                        bgColor: Color(0xffEFF9F9),
                        borderRad: 16,
                        needBorder: true,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15.0,
                            vertical: 12,
                          ),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppSubtitleText(
                                  text: 'Assigned Parking Space',
                                  fontSize: 14,
                                ),
                                SemiBoldText(text: 'A-08', fontSize: 25),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          widget.forDriverSide == true
              ? Container()
              : widget.forUpcomingBookings == true
              ? GestureDetector(
                  onTap: widget.forCompleted == true
                      ? () {}
                      : () {
                          Get.to(ParkingLocation.new);
                        },
                  child: CustomMultipurposeContainer(
                    needBorder: true,
                    borderRad: 20,
                    bgColor: Colors.white,

                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SemiBoldText(text: 'Parking Details'),
                          const Gap(6),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Image.asset(AppIcons.locationIcon, scale: 4.5),
                              const Gap(6),
                              const Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    SemiBoldText(text: 'Downtown Garage'),
                                    MediumText(
                                      text: '123 main street, downtown',
                                      fontSize: 14,
                                    ),
                                  ],
                                ),
                              ),
                              widget.forCompleted == true
                                  ? Container()
                                  : Image.asset(
                                      AppIcons.navigationIcon,
                                      scale: 5,
                                    ),
                            ],
                          ),
                          const Gap(10),

                          CustomMultipurposeContainer(
                            bgColor: AppColors.primaryColor.withAlpha(30),
                            borderRad: 20,
                            needBorder: true,
                            child: const Padding(
                              padding: EdgeInsets.all(15.0),
                              child: Align(
                                alignment: Alignment.topLeft,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AppSubtitleText(
                                      text: 'Your Parking Space',
                                      fontSize: 14,
                                    ),
                                    SemiBoldText(text: 'A-08', fontSize: 25),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              : widget.forDriverSide == true
              ? Container()
              : CustomMultipurposeContainer(
                  bgColor: AppColors.primaryColor.withAlpha(30),
                  borderRad: 20,
                  needBorder: true,
                  child: const Padding(
                    padding: EdgeInsets.all(15.0),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppSubtitleText(
                            text: 'Your Parking Space',
                            fontSize: 14,
                          ),
                          SemiBoldText(text: 'A-08', fontSize: 25),
                        ],
                      ),
                    ),
                  ),
                ),

          const Gap(16),
          widget.forDriverSide == true
              ? CustomMultipurposeContainer(
                  borderRad: 20,
                  needBorder: true,
                  bgColor: Colors.white,
                  child: bookingConfirmCard(
                    dateDriver: 'Dec 4, 2025',
                    timeDriver: '2:00 PM - 5:00 PM ',
                    durationDriver: '3 hours',
                    vehicleModelDriver: 'Toyota  Camry, White',
                    vehicleRegNum: '123456',
                    paymentMethodDriver: 'Stripe',
                    promoDiscountDriver: '-\$4.00',
                    youWillEarn: '\$18.00',
                    total: '\$20.00',
                  ),
                )
              : CustomMultipurposeContainer(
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
          const Gap(20),
          widget.forCompleted == true || widget.forCancelled == true
              ? Container()
              : widget.forDriverSide == true
              ? Container()
              : widget.forUpcomingBookings == true
              ? Column(
                  children: [
                    ZoomTapAnimation(
                      onTap: () {
                        Get.to(
                          () => const FastParking(forBookingDetails: true),
                        );
                      },
                      child: const CustomMultipurposeContainer(
                        bgColor: Colors.white,
                        needBorder: true,
                        child: Padding(
                          padding: EdgeInsets.all(18.0),
                          child: SemiBoldText(
                            text: 'Confirm Arrival with QR Code',
                            fontSize: 17,
                          ),
                        ),
                      ),
                    ),
                    const Gap(20),
                    CustomButton(
                      text: 'Confirm Arrival',
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return CustomAlertDialog(
                              horizontalButtons: true,
                              img: DialogIcons.confirmationIcon,
                              heading: 'Confirmation',
                              subHeading:
                                  'Are you sure you want to confirm your arrival at parking space?',
                              firstHorizButtonText: 'No',
                              firstHorizButtonColor: AppColors.greyColor,
                              firstHorizButtonTextColor: AppColors.blackColor,
                              secondHorizButtonText: 'Yes, Confirm',
                              secondHorizButtonTextColor: AppColors.whiteColor,
                              secondHorizButtonColor: AppColors.primaryColor,
                              secondHorizButtonOnTap: () {
                                Get.back();
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return CustomAlertDialog(
                                      img: DialogIcons.successIcon,
                                      heading: 'Arrival Confirmed',
                                      subHeading:
                                          'Congratulations! Your arrival at parking space booking has been confirmed successfully.',
                                      buttonName: 'Great',
                                      onTapped: () {
                                        Get.back();
                                        Get.back();
                                      },
                                    );
                                  },
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                    const Gap(20),
                    CustomButton(
                      text: 'Cancel Booking',
                      buttonColor: AppColors.errorColor,
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return CustomAlertDialog(
                              horizontalButtons: true,
                              img: DialogIcons.confirmationIcon,
                              heading: 'Confirmation',
                              subHeading:
                                  'Are you sure you want to cancel this booking?',
                              firstHorizButtonText: 'No',
                              firstHorizButtonColor: AppColors.greyColor,
                              firstHorizButtonTextColor: AppColors.blackColor,
                              secondHorizButtonText: 'Yes, Cancel',
                              secondHorizButtonTextColor: AppColors.whiteColor,
                              secondHorizButtonColor: AppColors.errorColor,
                              secondHorizButtonOnTap: () {
                                Get.back();
                                showDialog(
                                  context: context,
                                  builder: (BuildContext context) {
                                    return CustomAlertDialog(
                                      img: DialogIcons.successIcon,
                                      heading: 'Booking Cancelled',
                                      subHeading:
                                          'Congratulations! Your booking has been cancelled successfully.',
                                      buttonName: 'Great',
                                      onTapped: () {
                                        Get.back();
                                        Get.back();
                                      },
                                    );
                                  },
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                  ],
                )
              : widget.forDriverSide == true
              ? Container()
              : CustomButton(
                  text: 'Confirm Exit',
                  onTap: () {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return CustomAlertDialog(
                          horizontalButtons: true,
                          img: DialogIcons.confirmationIcon,
                          heading: 'Confirmation',
                          subHeading:
                              'Are you sure you want to exit from parking space?',
                          firstHorizButtonText: 'No',
                          firstHorizButtonColor: AppColors.greyColor,
                          firstHorizButtonTextColor: AppColors.blackColor,
                          secondHorizButtonText: 'Yes, Exit',
                          secondHorizButtonTextColor: AppColors.whiteColor,
                          secondHorizButtonColor: AppColors.primaryColor,
                          secondHorizButtonOnTap: () {
                            Get.back();
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return CustomAlertDialog(
                                  img: DialogIcons.successIcon,
                                  heading: 'Booking Completed!',
                                  subHeading:
                                      'Congratulations! Your parking space booking has been Completed successfully.',
                                  buttonName: 'Great',
                                  onTapped: () {
                                    Get.to(
                                      () => const CustomBottomNavBar(
                                        initialIndex: 1,
                                      ),
                                    );
                                  },
                                );
                              },
                            );
                          },
                        );
                      },
                    );
                  },
                ),
        ],
      ),
    );
  }

  Widget bookingConfirmCard({
    String? location,
    String? date,
    String? time,
    String? duration,
    String? vehicleModel,
    String? vehicleReg,
    String? paymentMethod,
    String? promoDiscount,
    String? total,

    /// if Driver Side
    String? dateDriver,
    String? timeDriver,
    String? durationDriver,
    String? vehicleRegNum,
    String? vehicleModelDriver,
    String? paymentMethodDriver,
    String? promoDiscountDriver,
    String? youWillEarn,
  }) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SemiBoldText(
            text: widget.forDriverSide == true
                ? 'Booking Details'
                : 'Your Booking Details',
            fontSize: 18,
          ),

          widget.forUpcomingBookings == true
              ? Column(
                  children: [
                    const SizedBox(height: 10),
                    SizedBox(
                      width: 25.w,
                      child: CustomMultipurposeContainer(
                        bgColor: AppColors.primaryColor.withAlpha(30),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: MediumText(
                            text: 'Upcoming',
                            fontSize: 12,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : Container(),

          widget.forCompleted == true
              ? Column(
                  children: [
                    const SizedBox(height: 10),
                    SizedBox(
                      width: 25.w,
                      child: CustomMultipurposeContainer(
                        bgColor: const Color(0xff34C759).withAlpha(30),
                        child: const Padding(
                          padding: EdgeInsets.all(4.0),
                          child: MediumText(
                            text: 'Completed',
                            fontSize: 12,
                            color: Color(0xff34C759),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : Container(),

          widget.forCancelled == true
              ? Column(
                  children: [
                    const SizedBox(height: 10),
                    SizedBox(
                      width: 25.w,
                      child: CustomMultipurposeContainer(
                        bgColor: AppColors.errorColor.withAlpha(30),
                        child: const Padding(
                          padding: EdgeInsets.all(4.0),
                          child: MediumText(
                            text: 'Cancelled',
                            fontSize: 12,
                            color: AppColors.errorColor,
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              : Container(),
          const SizedBox(height: 20),
          widget.forDriverSide == true
              ? Column(
                  children: [
                    bookingRow('Date', dateDriver ?? ''),
                    bookingRow('Time', timeDriver ?? ''),
                    bookingRow('Duration', durationDriver ?? ''),
                    bookingRow('Vehicle Model', vehicleModelDriver ?? ''),

                    bookingRow('Vehicle Reg. Number', vehicleRegNum ?? ''),
                    bookingRow('Payment Method', paymentMethodDriver ?? ''),
                    bookingRow(
                      'Promo Code Discount',
                      promoDiscountDriver ?? '',
                    ),
                  ],
                )
              : Column(
                  children: [
                    bookingRow('Location', location ?? ''),
                    bookingRow('Date', date ?? ''),
                    bookingRow('Time', time ?? ''),
                    bookingRow('Duration', duration ?? ''),
                    bookingRow('Vehicle Model', vehicleModel ?? ''),
                    bookingRow('Vehicle Reg. Number', vehicleReg ?? ''),
                    bookingRow('Payment Method', paymentMethod ?? ''),
                    bookingRow('Promo Code Discount', promoDiscount ?? ''),
                  ],
                ),

          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SemiBoldText(text: 'Total', fontSize: 16),
              SemiBoldText(text: total ?? '', fontSize: 20),
            ],
          ),
          const SizedBox(height: 5),

          widget.forCancelled == true
              ? Container()
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SemiBoldText(text: 'You Will Earn', fontSize: 16),
                    SemiBoldText(text: youWillEarn ?? '', fontSize: 20),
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
