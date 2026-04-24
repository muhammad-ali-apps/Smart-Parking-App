import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import '../constants/text_styles/bold_text.dart';

import 'booking_details.dart';
import 'booking_widgets/custom_booking_tile.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  int currentTabIndex = 0;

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
              const BoldText(text: 'Bookings', fontSize: 22),
              const Gap(10),
              AnimatedTabs(
                onTabChanged: (index) {
                  setState(() {
                    currentTabIndex = index;
                  });
                },
              ),
              const Gap(15),
              currentTabIndex == 0 ? activeBookings() : Container(),
              currentTabIndex == 1 ? upcomingBookings() : Container(),
              currentTabIndex == 2 ? completedBookings() : Container(),
              currentTabIndex == 3 ? cancelledBookings() : Container(),
            ],
          ),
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
            padding: const EdgeInsets.only(bottom: 16.0),
            child: GestureDetector(
              onTap: () {
                Get.to(BookingDetails.new);
              },
              child: const CustomBookingTile(
                garageName: 'Downtown Garage',
                address: '123 main street',
                date: 'Dec 3, 2025',
                timeRange: '2:00 PM - 5:00 PM',
                duration: '3 hrs',
                parkingSpace: 'A-12',
                totalCost: '24.00',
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
            padding: const EdgeInsets.only(bottom: 16.0),
            child: GestureDetector(
              onTap: () {
                Get.to(() => const BookingDetails(forUpcomingBookings: true));
              },
              child: const CustomBookingTile(
                garageName: 'Downtown Garage',
                address: '123 main street',
                date: 'Dec 3, 2025',
                timeRange: '2:00 PM - 5:00 PM',
                duration: '3 hrs',
                parkingSpace: 'A-12',
                totalCost: '24.00',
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
            padding: const EdgeInsets.only(bottom: 16.0),
            child: GestureDetector(
              onTap: () {
                Get.to(
                  () => const BookingDetails(
                    forUpcomingBookings: false,
                    forCompleted: true,
                  ),
                );
              },
              child: const CustomBookingTile(
                forCompletedBookings: true,

                garageName: 'Downtown Garage',
                address: '123 main street',
                date: 'Dec 3, 2025',
                timeRange: '2:00 PM - 5:00 PM',
                duration: '3 hrs',
                parkingSpace: 'A-12',
                totalCost: '24.00',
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
            padding: const EdgeInsets.only(bottom: 16.0),
            child: GestureDetector(
              onTap: () {
                Get.to(
                  () => const BookingDetails(
                    forUpcomingBookings: false,
                    forCompleted: false,
                    forCancelled: true,
                  ),
                );
              },
              child: const CustomBookingTile(
                forCompletedBookings: true,

                garageName: 'Downtown Garage',
                address: '123 main street',
                date: 'Dec 3, 2025',
                timeRange: '2:00 PM - 5:00 PM',
                duration: '3 hrs',
                parkingSpace: 'A-12',
                totalCost: '24.00',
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
      padding: const EdgeInsets.all(1),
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
                      fontFamily: isSelected ? 'semi-bold' : 'medium',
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
