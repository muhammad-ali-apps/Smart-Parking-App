import 'package:flutter/material.dart';

import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../views/constants/app_colors.dart';

class CustomButton extends StatefulWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.width,
    this.height,
    this.textSize,
    this.maxLines,
    this.onTap,
    this.buttonColor,
    this.buttonName,
    this.textColor,
    this.fontFamily,
    this.decoration,
    this.needZoomTapAnimation,
    this.borderRadius,
    this.border,
    this.prefixIcon,
    this.isLoading = false,
  });

  final String text;
  final String? fontFamily;
  final String? buttonName;
  final Color? textColor;
  final double? width;
  final double? height;
  final double? textSize;
  final double? borderRadius;
  final int? maxLines;
  final Function()? onTap;
  final Color? buttonColor;
  final Decoration? decoration;
  final bool? needZoomTapAnimation;
  final Border? border;
  final String? prefixIcon;
  final bool isLoading;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return ZoomTapAnimation(
      onTap: widget.isLoading ? null : widget.onTap,
      child: Container(
        height: widget.height ?? 57,
        width: widget.width,
        padding: const EdgeInsets.symmetric(horizontal: 5),
        decoration:
            widget.decoration ??
            BoxDecoration(
              borderRadius: BorderRadius.circular(widget.borderRadius ?? 45),
              color: widget.isLoading
                  ? (widget.buttonColor ?? AppColors.primaryColor).withValues(
                      alpha: 0.7,
                    )
                  : widget.buttonColor ?? AppColors.primaryColor,
              border: widget.border ?? Border.all(color: Colors.transparent),
            ),
        child: Center(
          child: widget.isLoading
              ? SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2.5,
                    color: widget.textColor ?? AppColors.whiteColor,
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (widget.prefixIcon != null) ...[
                      Image.asset(
                        widget.prefixIcon!,
                        scale: 4.8,
                        color: AppColors.secondaryColor,
                      ),
                      const SizedBox(width: 8),
                    ],
                    Text(
                      maxLines: widget.maxLines,
                      widget.text,
                      style: TextStyle(
                        color: widget.textColor ?? AppColors.whiteColor,
                        fontSize: widget.textSize ?? 16,
                        fontFamily: widget.fontFamily ?? 'semi-bold',
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
