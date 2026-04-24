import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../../app_widgets/custom_tiles/booking_tile_driver_side.dart';
import '../constants/text_styles/bold_text.dart';

import 'booking_details_driver.dart';

class BookingsScreenDriver extends StatefulWidget {
  const BookingsScreenDriver({super.key});

  @override
  State<BookingsScreenDriver> createState() => _BookingsScreenDriverState();
}

class _BookingsScreenDriverState extends State<BookingsScreenDriver> {
  int currentTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Gap(10),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.0),
              child: BoldText(text: 'Bookings', fontSize: 20),
            ),
            const Gap(10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18.0),
              child: AnimatedTabs(
                onTabChanged: (index) {
                  setState(() {
                    currentTabIndex = index;
                  });
                },
              ),
            ),
            const Gap(20),
            currentTabIndex == 0 ? activeBookings() : Container(),
            currentTabIndex == 1 ? upcomingBookings() : Container(),
            currentTabIndex == 2 ? completedBookings() : Container(),
            currentTabIndex == 3 ? cancelledBookings() : Container(),
          ],
        ),
      ),
    );
  }

  Widget activeBookings() {
    return Expanded(
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0, left: 16, right: 16),
            child: GestureDetector(
              onTap: () {
                Get.to(() => const BookingDetailsDriver(forDriverSide: true));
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
              ),
            ),
          );
        },
      ),
    );
  }

  Widget upcomingBookings() {
    return Expanded(
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0, left: 16, right: 16),
            child: GestureDetector(
              onTap: () {
                Get.to(
                  () => const BookingDetailsDriver(
                    forUpcomingBookings: true,
                    forDriverSide: true,
                  ),
                );
              },
              child: BookingTileDriverSide(
                userName: 'Courtney Henry',
                userImageUrl:
                    'https://img.freepik.com/premium-vector/male-face-avatar-icon-set-flat-design-social-media-profiles_1281173-3806.jpg?w=360',
                timeRange: '2:00 PM - 5:00 PM',
                duration: '3 hrs',
                assignedSpace: 'A-12',
                totalBill: '\$24',
                isActive: index == 0 ? true : false,

                isCompleted: index == 1 ? true : false,
                isCancelled: index == 2 ? true : false,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget completedBookings() {
    return Expanded(
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0, left: 16, right: 16),
            child: GestureDetector(
              onTap: () {
                Get.to(
                  () => const BookingDetailsDriver(
                    forUpcomingBookings: false,
                    forCompleted: true,
                    forDriverSide: true,
                  ),
                );
              },
              child: BookingTileDriverSide(
                userName: 'Courtney Henry',
                userImageUrl:
                    'https://img.freepik.com/premium-vector/male-face-avatar-icon-set-flat-design-social-media-profiles_1281173-3806.jpg?w=360',
                timeRange: '2:00 PM - 5:00 PM',
                duration: '3 hrs',
                assignedSpace: 'A-12',
                totalBill: '\$24',
                isActive: index == 0 ? true : false,
                isCompleted: index == 1 ? true : false,
                isCancelled: index == 2 ? true : false,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget cancelledBookings() {
    return Expanded(
      child: ListView.builder(
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        itemCount: 5,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 16.0, left: 16, right: 16),
            child: GestureDetector(
              onTap: () {
                Get.to(
                  () => const BookingDetailsDriver(
                    isCancelledFromDriverSide: true,
                    forCancelled: true,
                    forDriverSide: true,
                  ),
                );
              },
              child: BookingTileDriverSide(
                userName: 'Courtney Henry',
                userImageUrl:
                    'https://img.freepik.com/premium-vector/male-face-avatar-icon-set-flat-design-social-media-profiles_1281173-3806.jpg?w=360',
                timeRange: '2:00 PM - 5:00 PM',
                duration: '3 hrs',
                assignedSpace: 'A-12',
                totalBill: '\$24',
                isActive: index == 0 ? true : false,
                isCompleted: index == 1 ? true : false,
                isCancelled: index == 2 ? true : false,
              ),
            ),
          );
        },
      ),
    );
  }
}

class AnimatedTabs extends StatefulWidget {
  const AnimatedTabs({super.key, this.onTabChanged});
  final Function(int)? onTabChanged;

  @override
  State<AnimatedTabs> createState() => _AnimatedTabsState();
}

class _AnimatedTabsState extends State<AnimatedTabs> {
  int selectedIndex = 0;

  final List<String> tabs = ['Active', 'Upcoming', 'Completed', 'Canceled'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: const Color(0xFFEFEFEF),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        children: List.generate(tabs.length, (index) {
          final bool isSelected = selectedIndex == index;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3.0, vertical: 3),
              child: GestureDetector(
                onTap: () {
                  HapticFeedback.heavyImpact();
                  setState(() {
                    selectedIndex = index;
                  });
                  widget.onTabChanged?.call(index);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  curve: Curves.easeInOut,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF0C2D48) // active color
                        : Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  alignment: Alignment.center,
                  child: AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeInOut,
                    style: TextStyle(
                      fontSize: 11,
                      fontFamily: 'medium',
                      color: isSelected ? Colors.white : Colors.black,
                    ),
                    child: Text(tabs[index]),
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
