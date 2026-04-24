import 'package:flutter/material.dart';

import '../views/constants/app_colors.dart';

class CustomDivider extends StatelessWidget {
  const CustomDivider({super.key, this.color, this.thickness = 1.3});
  final Color? color;
  final double thickness;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15.0),
      child: Divider(
        color: color ?? AppColors.blackColor.withValues(alpha: 0.1),
        thickness: thickness,
        height: 0,
      ),
    );
  }
}
