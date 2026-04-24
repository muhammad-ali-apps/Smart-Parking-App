import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../app_widgets/alert_box/custom_alert_dialog.dart';
import '../../app_widgets/alert_box/password_confirm_dialog.dart';
import '../../app_widgets/custom_app_bar.dart';
import '../../app_widgets/custom_bottom_nav_bar.dart';
import '../../app_widgets/custom_button.dart';
import '../../app_widgets/custom_phone_field.dart';
import '../../app_widgets/text_fields/custom_text_field.dart';
import '../../app_widgets/user_profile_picker.dart';
import '../../controllers/auth_controller.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/text_styles/semi_bold_text.dart';
import 'edit_profile_otp_screen.dart';

class EditPersonalInfoScreen extends StatefulWidget {
  const EditPersonalInfoScreen({super.key});

  @override
  State<EditPersonalInfoScreen> createState() => _EditPersonalInfoScreenState();
}

class _EditPersonalInfoScreenState extends State<EditPersonalInfoScreen> {
  final authController = Get.find<AuthController>();

  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;

  // Store original values to detect changes
  late final String _originalEmail;
  late final String _originalPhone;
  late final String _originalCountryCode;

  // Track country code for phone field
  late String _selectedCountryCode;

  @override
  void initState() {
    super.initState();
    final user = authController.currentUser.value;

    nameController = TextEditingController(text: user?.name ?? '');
    emailController = TextEditingController(text: user?.email ?? '');
    phoneController = TextEditingController(text: user?.phoneNumber ?? '');

    _originalEmail = user?.email ?? '';
    _originalPhone = user?.phoneNumber ?? '';
    _originalCountryCode = user?.countryCode ?? '+1';
    _selectedCountryCode = _originalCountryCode;
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  /// Check if user has an email
  bool get _hasEmail =>
      (authController.currentUser.value?.email ?? '').isNotEmpty;

  /// Check if user has a phone number
  bool get _hasPhone =>
      (authController.currentUser.value?.phoneNumber ?? '').isNotEmpty;

  /// Whether the email value has been changed
  bool get _emailChanged =>
      emailController.text.trim().toLowerCase() != _originalEmail.toLowerCase();

  /// Whether the phone value has been changed
  bool get _phoneChanged =>
      phoneController.text.trim() != _originalPhone ||
      _selectedCountryCode != _originalCountryCode;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarr(title: 'Edit Personal info'),
      body: SafeArea(
        child: DelayedDisplay(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(17),
                  const ProfilePicker(forSettingScreen: true),
                  const Gap(20),

                  // Name field (editable)
                  CustomTextField(
                    controller: nameController,
                    fieldName: 'Full Name:',
                    hintText: 'Enter your name',
                    textCapitalization: TextCapitalization.words,
                  ),

                  // Email field (editable)
                  if (_hasEmail) ...[
                    const Gap(10),
                    CustomTextField(
                      controller: emailController,
                      fieldName: 'Email Address:',
                      hintText: 'Enter your email',
                      keyboardType: TextInputType.emailAddress,
                    ),
                  ],

                  // Phone field (editable, same style as sign up screen)
                  if (_hasPhone) ...[
                    const Gap(10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const DelayedDisplay(
                          child: SemiBoldText(
                            text: 'Phone Number:',
                            fontSize: 15,
                            color: AppColors.blackColor,
                          ),
                        ),
                        const Gap(7),
                        CountryCodePicker(
                          phoneController: phoneController,
                          dialCode: _originalCountryCode,
                          onCountryChanged: (dialCode) {
                            _selectedCountryCode = dialCode;
                          },
                        ),
                      ],
                    ),
                  ],

                  const Gap(17),
                ],
              ),
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30),
        child: Obx(
          () => CustomButton(
            text: 'Save Changes',
            isLoading: authController.isLoading.value,
            onTap: _saveProfile,
          ),
        ),
      ),
    );
  }

  /// Save profile via API
  Future<void> _saveProfile() async {
    final name = nameController.text.trim();
    if (name.isEmpty) {
      return;
    }

    final imagePath = authController.selectedImage.value?.path;

    // Determine which field changed (only handle one at a time)
    if (_emailChanged) {
      // Email changed → ask for password, then request OTP
      _showPasswordDialog(
        fieldType: 'email',
        newValue: emailController.text.trim(),
        name: name,
        imagePath: imagePath,
      );
      return;
    }

    if (_phoneChanged) {
      // Phone changed → ask for password, then request OTP
      // Send as "countryCode phoneNumber" format
      final newPhoneValue =
          '$_selectedCountryCode ${phoneController.text.trim()}';
      _showPasswordDialog(
        fieldType: 'phone',
        newValue: newPhoneValue,
        name: name,
        imagePath: imagePath,
      );
      return;
    }

    // Only name / image changed → use existing editProfile
    final success = await authController.editProfile(
      name: name,
      imagePath: imagePath,
    );

    if (success && mounted) {
      await showDialog(
        context: context,
        builder: (BuildContext context) {
          return CustomAlertDialog(
            img: DialogIcons.successIcon,
            heading: 'Profile Updated!',
            subHeading:
                'Congratulations! Your personal info has been updated successfully.',
            buttonName: 'Great',
            onTapped: () {
              Get.offAll(() => const CustomBottomNavBar(initialIndex: 2));
            },
          );
        },
      );
    }
  }

  /// Show password confirmation dialog, then call API
  void _showPasswordDialog({
    required String fieldType,
    required String newValue,
    required String name,
    String? imagePath,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => PasswordConfirmDialog(
        onConfirm: (password) {
          _requestFieldUpdate(
            fieldType: fieldType,
            newValue: newValue,
            password: password,
            name: name,
            imagePath: imagePath,
          );
        },
      ),
    );
  }

  /// Call requestEditProfileField and navigate to OTP screen on success
  Future<void> _requestFieldUpdate({
    required String fieldType,
    required String newValue,
    required String password,
    required String name,
    String? imagePath,
  }) async {
    final success = await authController.requestEditProfileField(
      fieldType: fieldType,
      newValue: newValue,
      password: password,
      name: name,
      imagePath: imagePath,
    );

    if (success && mounted) {
      await Get.to(
        () => EditProfileOtpScreen(
          forEmail: fieldType == 'email',
          displayContact: newValue,
        ),
      );
    }
  }
}
