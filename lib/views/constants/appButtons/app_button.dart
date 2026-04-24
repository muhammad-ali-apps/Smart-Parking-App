import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../constants/app_colors.dart';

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
    this.mainAxisAlignment,
    this.needZoomTapAnimation = true,
    this.padding,
    this.isSuffixIcon = false,
    this.isLoading = false,
  });

  final String text;
  final String? fontFamily;
  final String? buttonName;
  final Color? textColor;
  final double? width;
  final double? height;
  final double? textSize;
  final int? maxLines;
  final Function()? onTap;
  final Color? buttonColor;
  final EdgeInsets? padding;
  final Decoration? decoration;
  final MainAxisAlignment? mainAxisAlignment;
  final bool needZoomTapAnimation;
  final bool isSuffixIcon;
  final bool isLoading;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    final bool isStartAligned =
        widget.mainAxisAlignment == MainAxisAlignment.start;

    final Widget buttonContent = Container(
      height: widget.height ?? 57,
      width: widget.width,
      decoration:
          widget.decoration ??
          BoxDecoration(
            color: widget.isLoading
                ? (widget.buttonColor ?? AppColors.primaryColor).withValues(
                    alpha: 0.7,
                  )
                : widget.buttonColor ?? AppColors.primaryColor,
            borderRadius: BorderRadius.circular(45),
          ),
      padding:
          widget.padding ??
          (isStartAligned ? const EdgeInsets.only(left: 20) : null),
      child: widget.isLoading
          ? Center(
              child: SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: widget.textColor ?? AppColors.whiteColor,
                ),
              ),
            )
          : Row(
              mainAxisAlignment:
                  widget.mainAxisAlignment ?? MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    widget.text,
                    maxLines: widget.maxLines,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: widget.textColor ?? AppColors.whiteColor,
                      fontSize: widget.textSize ?? 17,
                      fontFamily: widget.fontFamily ?? 'semi-bold',
                    ),
                  ),
                ),
                if (widget.isSuffixIcon)
                  const Icon(CupertinoIcons.time, color: Colors.white),
              ],
            ),
    );

    // Wrap with ZoomTapAnimation only if enabled and not loading
    if (widget.needZoomTapAnimation && !widget.isLoading) {
      return ZoomTapAnimation(
        end: 0.95,
        begin: 1.0,
        endDuration: const Duration(milliseconds: 150),
        onTap: widget.onTap,
        child: buttonContent,
      );
    } else {
      return GestureDetector(
        onTap: widget.isLoading ? null : widget.onTap,
        child: buttonContent,
      );
    }
  }
}
