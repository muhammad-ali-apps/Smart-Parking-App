import 'dart:async';

import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/otp_field.dart';
import '../../controllers/auth_controller.dart';
import '../../utils/app_utils.dart';
import '../constants/app_colors.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/medium_text.dart';
import '../constants/text_styles/semi_bold_text.dart';

class EmailVerificationScreen extends StatefulWidget {
  const EmailVerificationScreen({
    super.key,
    required this.fromSignUp,
    required this.forEmail,
  });
  final bool fromSignUp;
  final bool forEmail;

  @override
  State<EmailVerificationScreen> createState() =>
      _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  final TextEditingController otpController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey();
  late FocusNode otpFocusNode;

  // Get AuthController instance
  final AuthController authController = Get.find<AuthController>();

  bool _resendVisible = false;
  int _countdown = 60;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    otpFocusNode = FocusNode();
    startTimer();

    // Show testing OTP snackbar for phone verification
    if (!widget.forEmail) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        AppUtils.showSuccess('For testing, use OTP: 0000');
      });
    }
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        if (_countdown > 0) {
          _countdown--;
        } else {
          _timer.cancel();
          _resendVisible = true;
        }
      });
    });
  }

  Future<void> resendOtp() async {
    // Call resend OTP API
    final success = await authController.resendOtp(forEmail: widget.forEmail);

    if (success) {
      setState(() {
        _countdown = 60;
        _resendVisible = false;
      });
      startTimer();
    }
  }

  /// Get the email or phone to display
  String get _displayContact {
    if (widget.forEmail) {
      return authController.emailController.text.trim();
    } else {
      return '${authController.selectedCountryCode.value} ${authController.phoneController.text.trim()}';
    }
  }

  /// Called when OTP is verified
  void _onOtpVerified() {
    if (widget.fromSignUp) {
      // Verify registration OTP
      authController.verifyRegistrationOtp(
        otp: otpController.text.trim(),
        forEmail: widget.forEmail,
      );
    } else {
      // Forgot password OTP verification
      authController.verifyForgotPasswordOtp(otp: otpController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarr(
        title: widget.forEmail
            ? 'Email Verification'
            : 'Phone Number Verification',
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: DelayedDisplay(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSubtitleText(
                      text: !widget.forEmail
                          ? 'Enter the verification code sent to your phone number "$_displayContact"'
                          : 'Enter the verification code sent to your email address "$_displayContact"',
                    ),
                    const Gap(65),
                    Obx(
                      () => OtpField(
                        otpController: otpController,
                        focusNode: otpFocusNode,
                        fromSignUp: widget.fromSignUp,
                        onVerified: _onOtpVerified,
                        forEmail: widget.forEmail,
                        isLoading: authController.isLoading.value,
                      ),
                    ),
                    const Gap(25),
                    _resendVisible
                        ? GestureDetector(
                            onTap: resendOtp,
                            child: Center(
                              child: SemiBoldText(
                                text: 'Resend',
                                fontSize: 15,
                                textAlign: TextAlign.center,
                                color: AppColors.blackColor.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              MediumText(
                                text: 'Re-send code in ',
                                fontSize: 15,
                                color: AppColors.blackColor.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                              Text(
                                _resendVisible
                                    ? ''
                                    : ' 00:${_countdown.toString().padLeft(2, '0')}',
                                style: TextStyle(
                                  color: AppColors.primaryColor,
                                  fontSize: 16,
                                  fontFamily: 'semi-bold',
                                ),
                              ),
                            ],
                          ),
                    const Gap(17),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
