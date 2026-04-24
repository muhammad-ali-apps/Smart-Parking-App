import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../views/constants/app_colors.dart';
import '../../views/constants/text_styles/app_subtitle_text.dart';
import '../../views/constants/text_styles/medium_text.dart';
import '../../views/constants/text_styles/semi_bold_text.dart';
import '../../views/home/parking_space_details.dart';
import '../custom_buttons/custom_multipurpose_container.dart';

class CustomNearbyParkingSpacesTile extends StatefulWidget {
  const CustomNearbyParkingSpacesTile({
    super.key,
    required this.title,
    required this.type,
    required this.distance,
    required this.price,
    this.isAvailable = true,
    this.hasIndoor = false,
    this.has24_7 = false,
    this.hasEVCharger = false,
  });
  final String title;
  final String type;
  final String distance;
  final String price;
  final bool isAvailable;
  final bool hasIndoor;
  final bool has24_7;
  final bool hasEVCharger;

  @override
  State<CustomNearbyParkingSpacesTile> createState() =>
      _CustomNearbyParkingSpacesTileState();
}

class _CustomNearbyParkingSpacesTileState
    extends State<CustomNearbyParkingSpacesTile> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Get.to(ParkingDetailScreen.new);
      },
      child: CustomMultipurposeContainer(
        bgColor: Colors.white,
        borderRad: 20,
        needBorder: true,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title and Price Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SemiBoldText(
                          text: widget.title,
                          fontSize: 18,
                          color: Colors.black,
                        ),
                        const Gap(4),
                        AppSubtitleText(text: widget.type, fontSize: 13),
                      ],
                    ),
                  ),
                  const Gap(12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      TweenAnimationBuilder<double>(
                        tween: Tween<double>(
                          begin: 0,
                          end: double.parse(widget.price),
                        ),
                        duration: const Duration(milliseconds: 2000),
                        curve: Curves.easeInOutCubic,
                        builder: (context, value, child) {
                          return SemiBoldText(
                            text: '\$${value.toStringAsFixed(0)}',
                            fontSize: 20,
                            color: Colors.black,
                          );
                        },
                      ),
                      const AppSubtitleText(text: 'per hour', fontSize: 12),
                    ],
                  ),
                ],
              ),
              const Gap(12),
              // Distance and Availability Row
              Row(
                children: [
                  Image.asset('assets/app_icons/location_icon.png', scale: 4),
                  const Gap(4),
                  AppSubtitleText(text: '${widget.distance} Km', fontSize: 13),
                  const Gap(16),
                  MediumText(
                    text: widget.isAvailable ? 'Available' : 'Unavailable',
                    fontSize: 12,
                    color: widget.isAvailable
                        ? AppColors.primaryColor
                        : Colors.red,
                  ),
                ],
              ),
              const Gap(12),
              // Amenities Tags
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    if (widget.hasIndoor) tags('Indoor'),
                    if (widget.hasIndoor &&
                        (widget.has24_7 || widget.hasEVCharger))
                      const Gap(8),
                    if (widget.has24_7) tags('24/7'),
                    if (widget.has24_7 && widget.hasEVCharger) const Gap(8),
                    if (widget.hasEVCharger) tags('EV Charger'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget tags(String text) {
    return CustomMultipurposeContainer(
      bgColor: Colors.grey.shade100,
      borderRad: 30,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 7.0, vertical: 4),
        child: MediumText(text: text, fontSize: 12, color: Colors.black87),
      ),
    );
  }
}
