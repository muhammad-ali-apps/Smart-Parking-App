import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../views/constants/appButtons/app_button.dart';
import '../views/constants/app_colors.dart';
import '../views/constants/text_styles/medium_text.dart';

class OtpField extends StatefulWidget {
  const OtpField({
    super.key,
    required this.otpController,
    required this.focusNode,
    this.forSignIn,
    this.onVerified,
    required this.fromSignUp,
    required this.forEmail,
    this.isLoading = false,
  });
  final TextEditingController otpController;
  final FocusNode focusNode;
  final VoidCallback? onVerified;
  final bool fromSignUp;
  final bool forEmail;
  final bool? forSignIn;
  final bool isLoading;

  @override
  State<OtpField> createState() => _OtpFieldState();
}

class _OtpFieldState extends State<OtpField> {
  final StreamController<ErrorAnimationType> errorController =
      StreamController<ErrorAnimationType>();
  bool hasError = false;
  String errorMessage = '';
  bool isOtpValid = false;

  @override
  void dispose() {
    errorController.close();
    super.dispose();
  }

  void vibratePhone() {
    HapticFeedback.heavyImpact();
  }

  void verifyOTP() {
    final String otp = widget.otpController.text;

    // Validate OTP length
    if (otp.length < 4) {
      errorController.add(ErrorAnimationType.shake);
      vibratePhone();
      setState(() {
        hasError = true;
        errorMessage = 'Please enter the complete OTP';
        isOtpValid = false;
      });
      return;
    }

    // Clear any previous errors
    setState(() {
      hasError = false;
      errorMessage = '';
      isOtpValid = true;
    });

    // Call the onVerified callback (parent handles API call)
    widget.onVerified?.call();
  }

  /// Show error from parent (e.g., wrong OTP from API)
  void showError(String message) {
    errorController.add(ErrorAnimationType.shake);
    vibratePhone();
    setState(() {
      hasError = true;
      errorMessage = message;
      isOtpValid = false;
    });
    widget.otpController.clear();
    FocusScope.of(context).requestFocus(widget.focusNode);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PinCodeTextField(
          autoFocus: true,
          focusNode: widget.focusNode,
          controller: widget.otpController,
          appContext: context,
          textStyle: const TextStyle(
            color: AppColors.blackColor,
            fontSize: 32,
            fontFamily: 'bold',
          ),
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          length: 4,
          obscureText: false,
          animationType: AnimationType.fade,
          pinTheme: PinTheme(
            borderWidth: 0.5,
            selectedColor: hasError
                ? AppColors.errorColor
                : (isOtpValid
                      ? AppColors.errorColor
                      : const Color(0xffF4C542).withValues(alpha: 0.4)),
            selectedFillColor: AppColors.whiteColor,
            activeColor: hasError
                ? AppColors.errorColor
                : const Color(0xffF4C542),
            activeFillColor: AppColors.whiteColor,
            shape: PinCodeFieldShape.box,
            errorBorderColor: AppColors.errorColor,
            errorBorderWidth: 1.2,
            activeBorderWidth: 1.6,
            inactiveColor: Colors.transparent,
            inactiveFillColor: AppColors.whiteColor,
            borderRadius: BorderRadius.circular(12),
            fieldHeight: 65,
            fieldWidth: 60,
          ),
          cursorColor: AppColors.blackColor,
          animationDuration: const Duration(milliseconds: 300),
          enableActiveFill: true,
          errorAnimationController: errorController,
          keyboardType: TextInputType.number,
          onChanged: (value) {
            setState(() {
              hasError = false;
              errorMessage = '';
            });
          },
          beforeTextPaste: (text) => true,
        ),
        if (hasError)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: MediumText(
              text: errorMessage,
              color: AppColors.errorColor,
              fontSize: 14,
            ),
          ),
        const SizedBox(height: 120),
        CustomButton(
          onTap: widget.isLoading ? null : verifyOTP,
          text: 'Verify',
          isLoading: widget.isLoading,
        ),
      ],
    );
  }
}
