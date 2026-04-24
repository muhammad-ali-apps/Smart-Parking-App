import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../controllers/location_controller.dart';
import '../../models/parking_location_model.dart';
import '../../views/constants/app_colors.dart';
import '../../views/constants/app_icons.dart';
import '../../views/constants/text_styles/app_subtitle_text.dart';
import '../../views/constants/text_styles/medium_text.dart';
import '../../views/constants/text_styles/semi_bold_text.dart';
import '../../views/locations/parking_details_driver.dart';
import '../custom_buttons/custom_multipurpose_container.dart';

class LocationsTile extends StatefulWidget {
  const LocationsTile({super.key, required this.location});
  final ParkingLocationModel location;

  @override
  State<LocationsTile> createState() => _LocationsTileState();
}

class _LocationsTileState extends State<LocationsTile> {
  late bool _isActive;

  @override
  void initState() {
    super.initState();
    _isActive = widget.location.status ?? true;
  }

  @override
  void didUpdateWidget(covariant LocationsTile oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.location.status != oldWidget.location.status) {
      _isActive = widget.location.status ?? true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final loc = widget.location;

    return CustomMultipurposeContainer(
      borderRad: 20,
      needBorder: true,
      bgColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SemiBoldText(
                        text: loc.locationName ?? 'Unnamed Location',
                        fontSize: 18,
                      ),
                      const SizedBox(height: 4),
                      AppSubtitleText(
                        text: loc.locationTypeName ?? '',
                        fontSize: 12,
                      ),
                    ],
                  ),
                ),
                Transform.scale(
                  scale: 0.8,
                  child: Switch(
                    padding: const EdgeInsets.all(0),
                    value: _isActive,
                    onChanged: (value) async {
                      // Optimistic Update
                      setState(() {
                        _isActive = value;
                      });

                      final success = await Get.find<LocationController>()
                          .updateParkingStatus(loc.id!, value);

                      // Revert if sync failed
                      if (!success) {
                        setState(() {
                          _isActive = !value;
                        });
                      }
                    },
                    trackOutlineColor: WidgetStateProperty.all(
                      Colors.transparent,
                    ),
                    activeThumbColor: Colors.white,
                    activeTrackColor: AppColors.secondaryColor,
                    inactiveThumbColor: AppColors.secondaryColor,
                    inactiveTrackColor: Colors.grey.shade400,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Image.asset('assets/app_icons/location.png', scale: 4.2),
                const SizedBox(width: 6),
                Expanded(
                  child: AppSubtitleText(text: loc.address ?? '', fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Image.asset(AppIcons.dollarIcon, scale: 5),
                const SizedBox(width: 6),
                MediumText(
                  text: '\$${loc.pricePerHour ?? '0'}/hr',
                  fontSize: 13,
                  color: AppColors.secondaryColor,
                ),
                const SizedBox(width: 16),
                Image.asset('assets/app_icons/calendar_icon.png', scale: 5),
                const SizedBox(width: 6),
                MediumText(
                  text: '${loc.completedBookingsCount ?? 0} Bookings',
                  fontSize: 13,
                  color: AppColors.secondaryColor,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: _isActive
                        ? AppColors.primaryColor.withAlpha(20)
                        : Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    _isActive ? 'Active' : 'Inactive',
                    style: TextStyle(
                      fontSize: 12,
                      fontFamily: 'semi-bold',
                      color: _isActive ? AppColors.primaryColor : Colors.black,
                    ),
                  ),
                ),
                const Spacer(),

                ZoomTapAnimation(
                  onTap: () {
                    Get.to(
                      () => ParkingDetailsDriver(location: widget.location),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.secondaryColor,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'View Details',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontFamily: 'semi-bold',
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
