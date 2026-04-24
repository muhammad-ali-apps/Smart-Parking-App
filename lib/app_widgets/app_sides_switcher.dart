import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../utils/storage_service.dart';
import '../views/constants/app_colors.dart';
import '../views/constants/app_icons.dart';
import '../views/constants/global_vars.dart';
import '../views/constants/text_styles/medium_text.dart';
import 'custom_bottom_nav_bar.dart';
import 'driver_side_bottombar/driver_side_bottombar.dart';

class SidesSwitcher extends StatefulWidget {
  const SidesSwitcher({super.key});

  @override
  State<SidesSwitcher> createState() => _SidesSwitcherState();
}

class _SidesSwitcherState extends State<SidesSwitcher> {
  int isSelected = 0;

  @override
  void initState() {
    super.initState();
    isSelected = GlobalVariables.userSide ? 0 : 1;
  }

  void _onTap(int index) {
    if (isSelected == index) return; // already on this side

    HapticFeedback.heavyImpact();

    final storage = Get.find<StorageService>();

    setState(() {
      isSelected = index;
      GlobalVariables.userSide = index == 0;
    });

    // Persist the selection
    storage.setUserSide(index == 0);

    if (index == 0) {
      Get.offAll(CustomBottomNavBar.new);
    } else {
      Get.offAll(DriverSideBottombar.new);
    }
  }

  Widget tabs({
    required int index,
    required String icon,
    required String label,
  }) {
    final bool selected = isSelected == index;

    return ZoomTapAnimation(
      onTap: () => _onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: selected ? AppColors.primaryColor : Colors.transparent,
        ),
        child: Row(
          children: [
            Image.asset(
              icon,
              scale: 3.5,
              color: selected ? Colors.white : Colors.white,
            ),
            const Gap(4),
            MediumText(
              text: selected ? label : '',
              fontSize: 10,
              color: selected ? Colors.white : Colors.white,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xff2A2929),
        borderRadius: BorderRadius.circular(40),
      ),
      padding: const EdgeInsets.all(3),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          tabs(index: 0, icon: AppIcons.userSideIcon, label: 'Driver'),
          const Gap(2),
          tabs(index: 1, icon: AppIcons.driverSideIcon, label: 'Owner'),
        ],
      ),
    );
  }
}
