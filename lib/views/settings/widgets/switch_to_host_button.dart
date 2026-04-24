import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:gap/gap.dart';

import '../../constants/app_colors.dart';
import '../../constants/text_styles/medium_text.dart';

class SwitchToHostButton extends StatelessWidget {
  const SwitchToHostButton({
    super.key,
    required this.icon,
    required this.text,
    required this.value,
    required this.onToggle,
    this.textColor,
    this.buttonColor,
    this.arrowColor,
    this.showSwitch = true,
  });
  final String icon;
  final String text;
  final Color? textColor;
  final Color? buttonColor;
  final Color? arrowColor;
  final bool showSwitch;

  final bool value;
  final ValueChanged<bool> onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(left: 10, right: 20, top: 10, bottom: 10),
      decoration: BoxDecoration(
        color: buttonColor ?? AppColors.whiteColor,
        border: Border.all(color: Colors.grey.withValues(alpha: 0.15)),
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.15),
            spreadRadius: 1,
            blurRadius: 6,
            offset: const Offset(3, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Image.asset(icon, scale: 3.5),
          const Gap(10),
          MediumText(
            text: text,
            fontSize: 14,
            color: textColor ?? AppColors.blackColor,
          ),
          const Spacer(),
          if (showSwitch)
            FlutterSwitch(
              value: value,
              width: 45,
              height: 25,
              toggleSize: 20,
              toggleColor: AppColors.whiteColor,
              activeColor: AppColors.secondaryColor,
              inactiveColor: AppColors.greyColor,
              inactiveToggleColor: AppColors.secondaryColor,
              padding: 3,
              onToggle: onToggle,
            ),
        ],
      ),
    );
  }
}
