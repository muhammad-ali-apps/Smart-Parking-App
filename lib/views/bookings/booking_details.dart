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

class BookingDetails extends StatefulWidget {
  const BookingDetails({
    super.key,
    this.forUpcomingBookings,
    this.forCompleted,
    this.forCancelled,
  });

  final bool? forUpcomingBookings;
  final bool? forCompleted;
  final bool? forCancelled;

  @override
  State<BookingDetails> createState() => _BookingDetailsState();
}

class _BookingDetailsState extends State<BookingDetails> {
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
                      borderRad: 18,
                      needBorder: true,
                      borderThickness: 1.5,
                      borderColor: AppColors.primaryColor,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: widget.forUpcomingBookings == true
                            ? const SemiBoldText(
                                text: 'Your spot is reserved',
                                fontSize: 20,
                                color: Color(0xff0A2A43),
                              )
                            : const Column(
                                children: [
                                  SemiBoldText(
                                    text: 'Booking Active',
                                    fontSize: 22,
                                    color: Color(0xff0A2A43),
                                  ),
                                  Gap(4),
                                  AppSubtitleText(
                                    text: 'Your spot is reserved',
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
                                Image.asset(AppIcons.timerIcon, scale: 3.5),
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
                            const Gap(5),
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
                                      color: const Color(0xff0A2A43),
                                    );
                                  },
                            ),
                            const Gap(7),
                            const AppSubtitleText(
                              text:
                                  'Ends at 5:00 PM. after that booking will automatically be marked as completed.',
                              fontSize: 13,
                              maxLines: 3,
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Gap(20),
                  ],
                ),
          // widget.forUpcomingBookings == true || widget.forCancelled == true
          //     ? GestureDetector(
          //         onTap: widget.forCompleted == true || widget.forCancelled == true
          //             ? () {}
          //             : () {
          //                 Get.to(() => ParkingLocation());
          //               },
          //         child: CustomMultipurposeContainer(
          //           needBorder: true,
          //           borderRad: 20,
          //           bgColor: Colors.white,
          //
          //           child: Padding(
          //             padding: const EdgeInsets.all(16.0),
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 SemiBoldText(text: "Parking Details"),
          //                 Gap(6),
          //                 Row(
          //                   crossAxisAlignment: CrossAxisAlignment.start,
          //                   children: [
          //                     Image.asset(AppIcons.locationIcon, scale: 4.5),
          //                     Gap(6),
          //                     Expanded(
          //                       child: Column(
          //                         crossAxisAlignment: CrossAxisAlignment.start,
          //
          //                         children: [
          //                           SemiBoldText(text: "Downtown Garage"),
          //                           MediumText(
          //                             text: "123 main street, downtown",
          //                             fontSize: 14,
          //                           ),
          //                         ],
          //                       ),
          //                     ),
          //                     widget.forCompleted == true || widget.forCancelled == true
          //                         ? Container()
          //                         : Image.asset(
          //                             AppIcons.navigationIcon,
          //                             scale: 5,
          //                           ),
          //                   ],
          //                 ),
          //                 Gap(10),
          //                 CustomMultipurposeContainer(
          //                   bgColor: AppColors.primaryColor.withAlpha(30),
          //                   borderRad: 20,
          //                   needBorder: true,
          //                   child: Padding(
          //                     padding: const EdgeInsets.all(15.0),
          //                     child: Align(
          //                       alignment: Alignment.topLeft,
          //                       child: Column(
          //                         crossAxisAlignment: CrossAxisAlignment.start,
          //                         children: [
          //                           AppSubtitleText(
          //                             text: "Your Parking Space",
          //                             fontSize: 14,
          //                           ),
          //                           SemiBoldText(text: "A-08", fontSize: 25),
          //                         ],
          //                       ),
          //                     ),
          //                   ),
          //                 ),
          //               ],
          //             ),
          //           ),
          //         ),
          //       )
          //     :
          GestureDetector(
            onTap: widget.forUpcomingBookings == true
                ? () {
                    Get.to(ParkingLocation.new);
                  }
                : () {},
            child: CustomMultipurposeContainer(
              needBorder: true,
              borderRad: 20,
              bgColor: Colors.white,

              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 14,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SemiBoldText(text: 'Parking Details', fontSize: 19),
                    const Gap(8),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset('assets/app_icons/location.png', scale: 3),
                        const Gap(8),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              SemiBoldText(
                                text: 'Downtown Garage',
                                fontSize: 16,
                              ),
                              MediumText(
                                text: '123 main street, downtown',
                                fontSize: 14,
                                height: 1.2,
                              ),
                            ],
                          ),
                        ),

                        // widget.forCompleted == true || widget.forCancelled == true
                        widget.forUpcomingBookings == true
                            ? Row(
                                children: [
                                  const Gap(10),
                                  Image.asset(
                                    AppIcons.navigationIcon,
                                    scale: 4,
                                  ),
                                ],
                              )
                            : Container(),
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
          ),

          // CustomMultipurposeContainer(
          //         bgColor: AppColors.primaryColor.withAlpha(30),
          //         borderRad: 20,
          //         needBorder: true,
          //         child: Padding(
          //           padding: const EdgeInsets.all(15.0),
          //           child: Align(
          //             alignment: Alignment.topLeft,
          //             child: Column(
          //               crossAxisAlignment: CrossAxisAlignment.start,
          //               children: [
          //                 AppSubtitleText(
          //                   text: "Your Parking Space",
          //                   fontSize: 14,
          //                 ),
          //                 SemiBoldText(text: "A-08", fontSize: 25),
          //               ],
          //             ),
          //           ),
          //         ),
          //       ),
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
          const Gap(20),
          widget.forCompleted == true || widget.forCancelled == true
              ? Container()
              : widget.forUpcomingBookings == true
              ? Column(
                  children: [
                    const Gap(13),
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
                          padding: EdgeInsets.all(16.0),
                          child: SemiBoldText(
                            text: 'Confirm Arrival With QR Code',
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                    const Gap(13),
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
                    const Gap(13),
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
              : Padding(
                  padding: const EdgeInsets.only(top: 20.0),
                  child: CustomButton(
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
                ),
        ],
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
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SemiBoldText(text: 'Your Booking Details', fontSize: 19),
          widget.forUpcomingBookings == true
              ? Column(
                  children: [
                    const SizedBox(height: 8),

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
              const SizedBox(width: 14),
              Expanded(
                child: SemiBoldText(text: value, textAlign: TextAlign.right),
              ),
            ],
          ),
          const CustomDivider(),
        ],
      ),
    );
  }
}
