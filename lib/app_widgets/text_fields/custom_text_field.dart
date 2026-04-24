import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../views/constants/app_colors.dart';
import '../../views/constants/text_styles/semi_bold_text.dart';

/// Custom Text Field
class CustomTextField extends StatefulWidget {
  const CustomTextField({
    super.key,
    this.hintText,
    this.suffixIcon,
    this.isObscure,
    this.prefixIcon,
    this.validator,
    this.keyboardType,
    this.suffixText,
    this.prefixText,
    this.onChanged,
    this.controller,
    this.inputFormatters,
    this.heading,
    this.enabled,
    this.maxLines,
    this.prefixIconColor,
    this.scale,
    this.onTap,
    this.fieldName,
    this.borderRadius,
    this.inputTextAlign,
    this.hintStyle,
    this.fontSizeOfHint,
    this.fillColor,
    this.hintColor = AppColors.hintTextColor,
    this.fieldHeight = 64,
    this.textColor = AppColors.blackColor,
    this.cursorColor = AppColors.blackColor,
    this.verticalContentPadding,
    this.onFieldSubmitted,
    this.focusNode,
    this.textCapitalization,
    this.textInputAction,
    this.label,
  });
  final String? hintText;
  final TextAlign? inputTextAlign;
  final Widget? suffixIcon;
  final String? prefixIcon;
  final bool? isObscure;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final FormFieldValidator<String>? validator;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onFieldSubmitted;
  final String? suffixText;
  final String? prefixText;
  final String? fieldName;
  final List<TextInputFormatter>? inputFormatters;
  final bool? enabled;
  final String? heading;
  final int? maxLines;
  final Color? prefixIconColor;
  final double? scale;
  final VoidCallback? onTap;
  final double? borderRadius;
  final TextStyle? hintStyle;
  final double? fontSizeOfHint;
  final Color? fillColor;
  final Color hintColor;
  final double fieldHeight;
  final Color textColor;
  final Color cursorColor;
  final double? verticalContentPadding;
  final FocusNode? focusNode;
  final TextCapitalization? textCapitalization;
  final TextInputAction? textInputAction;
  final Widget? label;

  @override
  State<CustomTextField> createState() => CustomTextFields();
}

class CustomTextFields extends State<CustomTextField> {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.fieldName != null) ...[
          DelayedDisplay(
            child: SemiBoldText(text: widget.fieldName!, fontSize: 15),
          ),
          const SizedBox(height: 5),
        ],
        DelayedDisplay(
          child: SizedBox(
            // height: widget.fieldHeight,
            child: TextFormField(
              textInputAction: widget.textInputAction,
              obscuringCharacter: '*',
              focusNode: widget.focusNode,

              textAlign: widget.inputTextAlign ?? TextAlign.start,
              readOnly: widget.enabled ?? false,
              keyboardType: widget.keyboardType,
              onFieldSubmitted: widget.onFieldSubmitted,
              validator: widget.validator,
              maxLines: widget.maxLines ?? 1,
              onTap: widget.onTap,
              obscureText: widget.isObscure ?? false,
              controller: widget.controller,
              cursorColor: widget.cursorColor,
              onChanged: widget.onChanged,
              inputFormatters: widget.inputFormatters ?? [],
              autovalidateMode: AutovalidateMode.onUserInteraction,
              textCapitalization:
                  widget.textCapitalization ?? TextCapitalization.sentences,
              style: TextStyle(
                fontSize: 16,
                fontFamily: 'semi-bold',
                color: widget.textColor,
              ),
              decoration: InputDecoration(
                label: widget.label,
                constraints: BoxConstraints(minHeight: 48, minWidth: 90.w),
                fillColor: widget.fillColor ?? AppColors.whiteColor,
                filled: true,
                suffixText: widget.suffixText ?? '',
                prefixText: widget.prefixText ?? '',
                prefixStyle: const TextStyle(
                  color: Colors.black,
                  fontFamily: 'semi-bold',
                  fontSize: 16,
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: widget.verticalContentPadding ?? 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? 35,
                  ),
                  borderSide: BorderSide(
                    color: Colors.black.withValues(alpha: 0.1),
                    width: 1,
                  ),
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? 35,
                  ),
                  borderSide: BorderSide(
                    color: Colors.black.withValues(alpha: 0.1),
                    width: 1,
                  ),
                ),

                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? 35,
                  ),
                  borderSide: BorderSide(
                    color: Colors.black.withValues(alpha: 0.1),
                    width: 1.2,
                  ),
                ),

                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? 35,
                  ),
                  borderSide: BorderSide(
                    color: Colors.black.withValues(alpha: 0.1),
                    width: 1,
                  ),
                ),

                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? 35,
                  ),
                  borderSide: const BorderSide(color: Colors.red, width: 1.3),
                ),

                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(
                    widget.borderRadius ?? 35,
                  ),
                  borderSide: const BorderSide(color: Colors.red, width: 1.3),
                ),

                hintText: widget.hintText,
                errorStyle: const TextStyle(
                  fontSize: 10,
                  color: Colors.red,
                  fontFamily: 'medium',
                ),
                errorMaxLines: 3,
                hintStyle:
                    widget.hintStyle ??
                    TextStyle(
                      fontSize: widget.fontSizeOfHint ?? 15,
                      fontFamily: 'medium',
                      color: widget.hintColor,
                    ),
                suffixIcon: widget.suffixIcon,
                suffixIconColor: Colors.grey,
                prefixIcon: widget.prefixIcon == null
                    ? null
                    : Padding(
                        padding: const EdgeInsets.only(left: 20.0, right: 10),
                        child: SizedBox(
                          width: 20,
                          height: 20,
                          child: Image.asset(
                            widget.prefixIcon!,
                            color:
                                widget.prefixIconColor ??
                                const Color(0xffA2A2A2),
                            scale: widget.scale,
                          ),
                        ),
                      ),
                prefixIconConstraints: const BoxConstraints(
                  maxHeight: 30,
                  minHeight: 30,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
