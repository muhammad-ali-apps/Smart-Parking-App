import 'package:cached_network_image/cached_network_image.dart';
import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../app_widgets/app_sides_switcher.dart';
import '../../app_widgets/avatar_placeholder.dart';
import '../../app_widgets/custom_buttons/custom_multipurpose_container.dart';
import '../../app_widgets/custom_tiles/booking_tile_driver_side.dart';
import '../../controllers/auth_controller.dart';
import '../bookings_driver/booking_details_driver.dart';
import '../constants/app_icons.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/medium_text.dart';
import '../constants/text_styles/semi_bold_text.dart';
import '../home/notification_screen/notification_screen.dart';
import 'wallet_screen.dart';

class DriverHome extends StatefulWidget {
  const DriverHome({super.key});

  @override
  State<DriverHome> createState() => _DriverHomeState();
}

class _DriverHomeState extends State<DriverHome>
    with SingleTickerProviderStateMixin {
  final AuthController authController = Get.find<AuthController>();
  bool isListView = false;
  late AnimationController _animationController;
  final TextEditingController searchController = TextEditingController();
  bool showWidget = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    searchController.addListener(() {
      setState(() {
        showWidget = searchController.text.trim().isNotEmpty;
      });
    });

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(15),
                homeAppBar(),
                const Gap(0),
                Expanded(
                  child: DelayedDisplay(
                    slidingBeginOffset: const Offset(0, 0),
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 15,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                stats(
                                  heading: '25',
                                  icon: AppIcons.calendarIcon,
                                  subheading: 'Today’s\nBookings',
                                ),
                                stats(
                                  heading: '5',
                                  icon: NavBarIcons.locationIcon,
                                  subheading: 'Active\nSpaces',
                                ),

                                stats(
                                  heading: '\$2.5k',
                                  icon: AppIcons.dollarIcon,
                                  subheading: 'This\nMonth',
                                ),
                              ],
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.0),
                            child: SemiBoldText(
                              text: 'Today’s Booking',
                              fontSize: 20,
                            ),
                          ),
                          const Gap(10),
                          todaysBooking(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget todaysBooking() {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      shrinkWrap: true,
      itemCount: 5,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0, left: 16, right: 16),
          child: GestureDetector(
            onTap: () {
              Get.to(
                () => BookingDetailsDriver(
                  forDriverSide: true,
                  forCompleted: index == 1 ? true : false,
                  forUpcomingBookings: index == 2 ? true : false,
                  forCancelled: index == 3 ? true : false,
                ),
              );
            },
            child: BookingTileDriverSide(
              userName: 'Cameron Williamson',
              userImageUrl:
                  'https://img.freepik.com/premium-vector/male-face-avatar-icon-set-flat-design-social-media-profiles_1281173-3806.jpg?w=360',
              timeRange: '2:00 PM - 5:00 PM',
              duration: '3 hrs',
              assignedSpace: 'A-12',
              totalBill: '\$24',
              isActive: index == 0 ? true : false,
              isCompleted: index == 1 ? true : false,
              isCancelled: index == 2 ? true : false,
              isUpcoming: index == 3 ? true : false,
            ),
          ),
        );
      },
    );
  }

  Widget homeAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Row(
            children: [
              Center(
                child: Obx(() {
                  final user = authController.currentUser.value;
                  final profileImage = user?.profileImage;
                  return ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(100),
                    child: profileImage != null && profileImage.isNotEmpty
                        ? CachedNetworkImage(
                            imageUrl: profileImage,
                            width: 49,
                            height: 49,
                            fit: BoxFit.cover,
                            placeholder: (context, url) =>
                                const AvatarPlaceholder(),
                            errorWidget: (context, url, error) =>
                                const AvatarPlaceholder(),
                          )
                        : const AvatarPlaceholder(),
                  );
                }),
              ),
              const Gap(10),
              Expanded(
                child: Obx(() {
                  final user = authController.currentUser.value;
                  final name = user?.name ?? 'User';
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppSubtitleText(
                        text: 'Welcome back,',
                        fontSize: 11,
                      ),
                      SemiBoldText(
                        text: name,
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ],
                  );
                }),
              ),
              const SidesSwitcher(),
              const Gap(10),
              GestureDetector(
                onTap: () {
                  HapticFeedback.heavyImpact();
                  Get.to(WalletScreen.new);
                },
                child: DelayedDisplay(
                  child: Image.asset(AppIcons.walletIcon, scale: 4.1),
                ),
              ),
              const Gap(8),
              GestureDetector(
                onTap: () {
                  Get.to(NotificationScreen.new);
                },
                child: DelayedDisplay(
                  child: Image.asset(AppIcons.notificationIcon, scale: 4.1),
                ),
              ),
            ],
          ),
          // Gap(4),
          //
          // Row(
          //   children: [
          //     Expanded(
          //       child: Container(
          //         decoration: BoxDecoration(
          //           border: Border.all(color: Colors.black12, width: 1),
          //           borderRadius: BorderRadius.circular(30),
          //         ),
          //         child: TextField(
          //           controller: searchController,
          //           decoration: InputDecoration(
          //             hintText: 'Search location',
          //             hintStyle: const TextStyle(
          //               fontFamily: "medium",
          //               color: Colors.black38,
          //               fontSize: 12,
          //               fontWeight: FontWeight.w400,
          //             ),
          //             prefixIcon: Image.asset(AppIcons.searchIcon, scale: 4),
          //             border: InputBorder.none,
          //             contentPadding: const EdgeInsets.symmetric(
          //               horizontal: 16,
          //               vertical: 12,
          //             ),
          //             isDense: true,
          //           ),
          //           style: const TextStyle(
          //             fontSize: 16,
          //             fontFamily: "semi-bold",
          //           ),
          //         ),
          //       ),
          //     ),
          //     Gap(10),
          //     ZoomTapAnimation(
          //       onTap: () => showFilterBottomSheet(context),
          //       child: Container(
          //         height: 45,
          //         width: 45,
          //         decoration: BoxDecoration(
          //           shape: BoxShape.circle,
          //           border: Border.all(color: Colors.black26),
          //         ),
          //         child: Icon(Icons.tune, size: 25, color: Colors.black),
          //       ),
          //     ),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget stats({String? icon, String? heading, String? subheading}) {
    return DelayedDisplay(
      slidingBeginOffset: const Offset(0, 0),
      child: SizedBox(
        width: 29.5.w,
        child: CustomMultipurposeContainer(
          bgColor: Colors.white,
          needBorder: true,
          borderRad: 15,
          child: Column(
            children: [
              const Gap(20),

              Image.asset(icon!, scale: 3, color: Colors.black),
              const Gap(8),
              SemiBoldText(
                text: heading!,
                fontSize: 24,
                textAlign: TextAlign.center,
              ),
              const Gap(8),
              SizedBox(
                child: MediumText(
                  text: subheading!,
                  fontSize: 13,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                ),
              ),
              const Gap(20),
            ],
          ),
        ),
      ),
    );
  }
}
