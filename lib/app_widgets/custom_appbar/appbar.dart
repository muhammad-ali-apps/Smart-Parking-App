import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAppBarr extends StatefulWidget implements PreferredSizeWidget {
  const CustomAppBarr({
    super.key,
    this.title,
    this.action,
    this.appBarBackGroundColor,
    this.backIconColor,
    this.showBackIcon = true,
    this.onTap,
  });

  final String? title;
  final Widget? action;
  final Color? appBarBackGroundColor;
  final Color? backIconColor;
  final bool showBackIcon;
  final VoidCallback? onTap;

  @override
  State<CustomAppBarr> createState() => _CustomAppBarrState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _CustomAppBarrState extends State<CustomAppBarr> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      // backgroundColor: widget.appBarBackGroundColor ?? Colors.white,
      backgroundColor: const Color(0xffFAFAFA),
      scrolledUnderElevation: 0,
      leading: widget.showBackIcon
          ? GestureDetector(
              onTap: () {
                if (widget.onTap != null) {
                  widget.onTap!();
                } else {
                  Get.back();
                }
              },
              child: Padding(
                padding: const EdgeInsets.only(left: 4),
                child: Icon(
                  Icons.arrow_back,
                  color: widget.backIconColor ?? Colors.black,
                  size: 25,
                ),
              ),
            )
          : null,
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 20.0),
          child: widget.action ?? const SizedBox.shrink(),
        ),
      ],
      titleSpacing: widget.showBackIcon ? 0 : 20,
      title: Text(
        widget.title.toString(),
        style: const TextStyle(
          color: Colors.black,
          fontSize: 18,
          fontFamily: 'bold',
        ),
      ),
    );
  }
}
