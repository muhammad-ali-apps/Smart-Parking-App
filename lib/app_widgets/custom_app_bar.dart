import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../views/constants/app_colors.dart';

class CustomAppBarr extends StatefulWidget implements PreferredSizeWidget {
  const CustomAppBarr({
    super.key,
    this.title,
    this.actions,
    this.backIconColor,
    this.titleSize = 19,
    this.onTapLeading,
    this.isLeading = true,
    this.backgroundColor,
    this.titleColor,
  });

  final String? title;
  final Widget? actions;
  final Color? backIconColor;
  final double titleSize;
  final VoidCallback? onTapLeading;
  final bool isLeading;
  final Color? backgroundColor;
  final Color? titleColor;

  @override
  State<CustomAppBarr> createState() => _CustomAppBarrState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _CustomAppBarrState extends State<CustomAppBarr> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: widget.backgroundColor ?? AppColors.scaffoldColor,
      centerTitle: false,
      automaticallyImplyLeading: false,
      scrolledUnderElevation: 0,
      leading: widget.isLeading
          ? GestureDetector(
              onTap: () {
                if (widget.onTapLeading != null) {
                  widget.onTapLeading!();
                } else {
                  Get.back();
                }
              },
              child: Icon(
                Icons.arrow_back,
                color: widget.backIconColor ?? AppColors.blackColor,
                size: 25,
              ),
            )
          : null,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: widget.actions ?? const SizedBox.shrink(),
        ),
      ],
      titleSpacing: widget.isLeading ? -5 : 20,
      title: Text(
        widget.title.toString(),
        style: TextStyle(
          color: widget.titleColor ?? AppColors.blackColor,
          fontSize: widget.titleSize,
          fontFamily: 'bold',
        ),
      ),
    );
  }
}
