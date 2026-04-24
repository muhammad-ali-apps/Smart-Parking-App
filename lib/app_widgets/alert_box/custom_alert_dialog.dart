import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../views/constants/appButtons/app_button.dart';
import '../../views/constants/app_colors.dart';

class CustomAlertDialog extends StatefulWidget {
  const CustomAlertDialog({
    super.key,
    this.img,
    this.heading,
    this.subHeading,
    this.buttonName,
    this.onTapped,
    this.newButton,
    this.secondButtonName,
    this.horizontalButtons,
    this.firstHorizButtonText,
    this.secondHorizButtonText,
    this.firstHorizButtonColor,
    this.secondHorizButtonColor,
    this.secondHorizButtonTextColor,
    this.firstHorizButtonTextColor,
    this.secondHorizButtonOnTap,
    this.buttonColor,
    this.subHeadingColor,
    this.firstButtonWidth,
    this.secondButtonWidth,
    this.qrImageUrl,
    this.onDownloadQr,
  });

  final String? img;
  final String? heading;
  final String? subHeading;
  final String? buttonName;
  final String? secondButtonName;
  final Function()? onTapped;
  final bool? newButton;
  final bool? horizontalButtons;
  final String? firstHorizButtonText;
  final Color? firstHorizButtonTextColor;
  final Color? firstHorizButtonColor;
  final Color? secondHorizButtonColor;
  final String? secondHorizButtonText;
  final Color? secondHorizButtonTextColor;
  final VoidCallback? secondHorizButtonOnTap;
  final Color? buttonColor;
  final Color? subHeadingColor;
  final double? firstButtonWidth;
  final double? secondButtonWidth;
  final String? qrImageUrl;
  final VoidCallback? onDownloadQr;

  @override
  State<CustomAlertDialog> createState() => _CustomAlertDialogState();
}

class _CustomAlertDialogState extends State<CustomAlertDialog>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutBack, // zoom-in bounce effect
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward(); // Start animation when dialog opens
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 30),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        elevation: 0,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: Container(
              width: 80.w,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: AppColors.whiteColor,
              ),
              child: Stack(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Align(
                      //   alignment: Alignment.topRight,
                      //   child: GestureDetector(
                      //     onTap: () => Navigator.of(context).pop(),
                      //     child: Icon(
                      //       Icons.close,
                      //       size: 30,
                      //       color: AppColors.blackColor,
                      //     ),
                      //   ),
                      // ),
                      if (widget.img != null) ...[
                        Image.asset(widget.img!, scale: 4.5),
                        const SizedBox(height: 20),
                      ],
                      if (widget.heading != null) ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2.0),
                          child: Text(
                            widget.heading!,
                            style: const TextStyle(
                              fontSize: 23,
                              height: 1.2,
                              fontFamily: 'bold',
                              color: AppColors.blackColor,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 15),
                      ],
                      if (widget.subHeading != null) ...[
                        Text(
                          widget.subHeading!,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            height: 1.7,
                            fontSize: 13,
                            fontFamily: 'medium',
                            color:
                                widget.subHeadingColor ??
                                AppColors.blackColor.withValues(alpha: 0.5),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                      if (widget.qrImageUrl != null) ...[
                        CachedNetworkImage(
                          imageUrl: widget.qrImageUrl!,
                          width: 160,
                          height: 160,
                          fit: BoxFit.contain,
                          placeholder: (context, url) => const SizedBox(
                            width: 160,
                            height: 160,
                            child: Center(child: CircularProgressIndicator()),
                          ),
                          errorWidget: (context, url, error) => const SizedBox(
                            width: 160,
                            height: 160,
                            child: Center(
                              child: Icon(
                                Icons.qr_code,
                                size: 80,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (widget.onDownloadQr != null)
                          ZoomTapAnimation(
                            onTap: widget.onDownloadQr,
                            child: Container(
                              height: 52,
                              width: 90.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                border: Border.all(
                                  color: AppColors.primaryColor,
                                  width: 1.5,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  'Download QR Code',
                                  style: TextStyle(
                                    color: AppColors.primaryColor,
                                    fontSize: 15,
                                    fontFamily: 'semi-bold',
                                  ),
                                ),
                              ),
                            ),
                          ),
                        const SizedBox(height: 16),
                      ],
                      widget.horizontalButtons == true
                          ? Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomButton(
                                  height: 52,
                                  width: widget.firstButtonWidth ?? 26.w,
                                  onTap: () {
                                    Navigator.of(context).pop();
                                  },
                                  buttonColor:
                                      widget.firstHorizButtonColor ??
                                      const Color(0xff696968),
                                  text: widget.firstHorizButtonText.toString(),
                                  textColor: widget.firstHorizButtonTextColor,
                                  textSize: 15,
                                ),
                                CustomButton(
                                  height: 52,
                                  width: widget.secondButtonWidth ?? 38.w,
                                  onTap: widget.secondHorizButtonOnTap,
                                  buttonColor: widget.secondHorizButtonColor,
                                  text: widget.secondHorizButtonText.toString(),
                                  textColor:
                                      widget.secondHorizButtonTextColor ??
                                      AppColors.blackColor,
                                  textSize: 15,
                                ),
                              ],
                            )
                          : ZoomTapAnimation(
                              onTap: widget.onTapped,
                              child: Container(
                                height: 52,
                                width: 90.w,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color:
                                      widget.buttonColor ??
                                      AppColors.primaryColor,
                                ),
                                child: Center(
                                  child: Text(
                                    widget.buttonName ?? 'Continue',
                                    style: TextStyle(
                                      color: AppColors.whiteColor,
                                      fontSize: 15,
                                      fontFamily: 'bold',
                                    ),
                                  ),
                                ),
                              ),
                            ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
