import 'dart:async';

import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../app_widgets/alert_box/custom_alert_dialog.dart';
import '../../app_widgets/custom_app_bar.dart';
import '../../app_widgets/custom_bottom_nav_bar.dart';
import '../../app_widgets/otp_field.dart';
import '../../controllers/auth_controller.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/medium_text.dart';
import '../constants/text_styles/semi_bold_text.dart';

/// OTP verification screen for editing profile email/phone.
class EditProfileOtpScreen extends StatefulWidget {
  const EditProfileOtpScreen({
    super.key,
    required this.forEmail,
    required this.displayContact,
  });

  /// Whether the OTP was sent for an email change (true) or phone change (false).
  final bool forEmail;

  /// The new email/phone to display to the user.
  final String displayContact;

  @override
  State<EditProfileOtpScreen> createState() => _EditProfileOtpScreenState();
}

class _EditProfileOtpScreenState extends State<EditProfileOtpScreen> {
  final TextEditingController otpController = TextEditingController();
  late FocusNode otpFocusNode;
  final authController = Get.find<AuthController>();

  bool _resendVisible = false;
  int _countdown = 60;
  late Timer _timer;

  @override
  void initState() {
    super.initState();
    otpFocusNode = FocusNode();
    _startTimer();
  }

  @override
  void dispose() {
    _timer.cancel();
    otpController.dispose();
    otpFocusNode.dispose();
    super.dispose();
  }

  void _startTimer() {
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

  Future<void> _resendOtp() async {
    final success = await authController.resendEditProfileOtp();
    if (success) {
      setState(() {
        _countdown = 60;
        _resendVisible = false;
      });
      _startTimer();
    }
  }

  /// Called when OTP is verified by the OtpField widget.
  Future<void> _onOtpVerified() async {
    final otp = otpController.text.trim();
    final success = await authController.verifyEditProfileOtp(otp: otp);

    if (success && mounted) {
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return CustomAlertDialog(
            img: DialogIcons.successIcon,
            heading: 'Profile Updated!',
            subHeading: widget.forEmail
                ? 'Your email address has been updated successfully.'
                : 'Your phone number has been updated successfully.',
            buttonName: 'Great',
            onTapped: () {
              Get.offAll(() => const CustomBottomNavBar(initialIndex: 2));
            },
          );
        },
      );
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
        child: DelayedDisplay(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppSubtitleText(
                    text: widget.forEmail
                        ? 'Enter the verification code sent to your new email address "${widget.displayContact}"'
                        : 'Enter the verification code sent to your new phone number "${widget.displayContact}"',
                  ),
                  const Gap(65),
                  Obx(
                    () => OtpField(
                      otpController: otpController,
                      focusNode: otpFocusNode,
                      fromSignUp: false,
                      onVerified: _onOtpVerified,
                      forEmail: widget.forEmail,
                      isLoading: authController.isLoading.value,
                    ),
                  ),
                  const Gap(25),
                  _resendVisible
                      ? GestureDetector(
                          onTap: _resendOtp,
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
    );
  }
}
