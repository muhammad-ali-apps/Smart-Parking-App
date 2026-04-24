import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../constants/app_colors.dart';
import '../../constants/app_icons.dart';
import '../../constants/text_styles/medium_text.dart';

class SettingsButton extends StatefulWidget {
  const SettingsButton({
    super.key,
    required this.icon,
    required this.text,
    required this.onTap,
    this.textColor,
    this.buttonColor,
    this.arrowColor,
    this.showSwitch = false,
  });
  final String icon;
  final String text;
  final Function() onTap;
  final Color? textColor;
  final Color? buttonColor;
  final Color? arrowColor;
  final bool showSwitch;

  @override
  State<SettingsButton> createState() => _SettingsButtonState();
}

class _SettingsButtonState extends State<SettingsButton> {
  @override
  Widget build(BuildContext context) {
    return ZoomTapAnimation(
      child: GestureDetector(
        onTap: widget.onTap,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.only(
            left: 10,
            right: 20,
            top: 9,
            bottom: 9,
          ),
          decoration: BoxDecoration(
            color: widget.buttonColor ?? AppColors.whiteColor,
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: Colors.black.withAlpha(20), width: 0.5),
          ),
          child: Row(
            children: [
              Image.asset(widget.icon, scale: 3.5),
              const Gap(13),
              MediumText(
                text: widget.text,
                fontSize: 15,
                color:
                    widget.textColor ??
                    AppColors.blackColor.withValues(alpha: 0.7),
              ),
              const Spacer(),
              Image.asset(
                SettingsIcons.rightArrowIcon,
                scale: 3.5,
                color: widget.arrowColor ?? AppColors.blackColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
