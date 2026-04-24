import 'package:flutter/material.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:sizer/sizer.dart';

import '../views/constants/app_colors.dart';
import '../views/constants/custom_validators.dart';

class CountryCodePicker extends StatefulWidget {
  const CountryCodePicker({
    super.key,
    this.dialCode,
    this.isoCode,
    this.phoneNumber,
    this.hintText,
    this.phoneController,
    this.onCountryChanged,
    this.focusNode,
    this.textInputAction,
    this.onFieldSubmitted,
  });

  final String? dialCode;
  final String? isoCode;
  final String? phoneNumber;
  final String? hintText;
  final TextEditingController? phoneController;
  final void Function(String dialCode)? onCountryChanged;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onFieldSubmitted;

  @override
  State<CountryCodePicker> createState() => _CountryCodePickerState();
}

class _CountryCodePickerState extends State<CountryCodePicker> {
  PhoneNumber number = PhoneNumber(isoCode: 'US', dialCode: '+1');
  late final TextEditingController _phoneController;

  String? dialCode;
  String? isoCode;
  String? phoneNumber;

  @override
  void initState() {
    super.initState();
    _phoneController = widget.phoneController ?? TextEditingController();
    number = PhoneNumber(
      isoCode: widget.isoCode ?? 'US',
      dialCode: widget.dialCode ?? '+1',
    );
    dialCode = widget.dialCode ?? '+1';
    isoCode = widget.isoCode;
    phoneNumber = widget.phoneNumber;

    // If dialCode is provided but isoCode is not, resolve the correct isoCode
    if (widget.isoCode == null && widget.dialCode != null) {
      _resolveCountryFromDialCode(widget.dialCode!);
    }

    // Notify parent about initial country code
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onCountryChanged?.call(dialCode ?? '+1');
    });

    if (widget.phoneNumber != null) {
      _phoneController.text = widget.phoneNumber!.replaceAll(
        widget.dialCode ?? '',
        '',
      );
    }
  }

  /// Resolve ISO code from dial code so the correct country flag is shown
  Future<void> _resolveCountryFromDialCode(String dial) async {
    try {
      // Use a dummy number with the dial code to resolve the region
      final resolved = await PhoneNumber.getRegionInfoFromPhoneNumber(
        '${dial}000000000',
      );
      if (mounted && resolved.isoCode != null) {
        setState(() {
          isoCode = resolved.isoCode;
          number = PhoneNumber(isoCode: resolved.isoCode!, dialCode: dial);
        });
      }
    } catch (_) {
      // If resolution fails, keep the default (US)
    }
  }

  @override
  Widget build(BuildContext context) {
    // We use a FormField so our custom error shows BELOW the box.
    return FormField<String>(
      validator: (_) => CustomValidator.number(_phoneController.text),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      builder: (field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // The original box
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                color: AppColors.whiteColor,
                border: Border.all(color: Colors.black.withAlpha(20)),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                children: [
                  // Country selector
                  SizedBox(
                    width: 18.w,
                    child: InternationalPhoneNumberInput(
                      onInputChanged: (PhoneNumber n) {
                        if (_phoneController.text.isNotEmpty &&
                            _phoneController.text.startsWith('0')) {
                          _phoneController.clear();
                          setState(() {});
                          return;
                        }
                        dialCode = n.dialCode;
                        isoCode = n.isoCode;
                        phoneNumber = n.phoneNumber;
                        // Notify parent about country code change
                        widget.onCountryChanged?.call(dialCode ?? '+1');
                        setState(() {});
                      },
                      onInputValidated: (bool _) {},
                      selectorConfig: const SelectorConfig(
                        selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
                        setSelectorButtonAsPrefixIcon: true,
                        showFlags: false,
                        trailingSpace: false,
                      ),
                      isEnabled: widget.phoneNumber == null,
                      ignoreBlank: true,
                      autoValidateMode: AutovalidateMode.disabled,
                      inputDecoration: const InputDecoration(
                        border: InputBorder.none,
                        isCollapsed: true,
                        contentPadding: EdgeInsets.zero,
                        errorStyle: TextStyle(height: 0, fontSize: 0),
                        // ADD THESE TWO LINES:
                        counterText: '',
                        hintText: '',
                      ),
                      initialValue: number,
                      textFieldController: TextEditingController(),
                      selectorTextStyle: const TextStyle(
                        fontSize: 15,
                        fontFamily: 'semi-bold',
                        color: Colors.black,
                      ),
                      // ADD THIS:
                      spaceBetweenSelectorAndTextField: 0,
                      formatInput: false,
                      // Optionally make the text field non-interactive
                      textStyle: const TextStyle(fontSize: 0, height: 0),
                    ),
                  ),

                  // Image.asset(AuthIcons.dropdownIcon, scale: 4,),
                  // Gap(10),
                  // Divider
                  Container(
                    margin: const EdgeInsets.only(right: 16),
                    height: 25,
                    width: 1.5,
                    color: AppColors.blackColor.withValues(alpha: 0.15),
                  ),

                  // Phone number field (keeps FormField in sync)
                  Expanded(
                    child: TextFormField(
                      controller: _phoneController,
                      focusNode: widget.focusNode,
                      textInputAction: widget.textInputAction,
                      onFieldSubmitted: widget.onFieldSubmitted,
                      keyboardType: TextInputType.phone,
                      onChanged: field.didChange,
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: widget.hintText ?? '0000 0000 0000',
                        hintStyle: const TextStyle(
                          fontSize: 14,
                          fontFamily: 'medium',
                          color: Colors.black54,
                        ),
                        // also hides this field’s own inline error
                        errorStyle: const TextStyle(height: 0, fontSize: 0),
                      ),
                      style: const TextStyle(
                        fontSize: 15,
                        fontFamily: 'semi-bold',
                        color: AppColors.blackColor,
                      ),
                      cursorColor: AppColors.blackColor,
                    ),
                  ),
                ],
              ),
            ),

            // --- Single error BELOW the box ---
            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 6, left: 12),
                child: Text(
                  field.errorText!,
                  style: const TextStyle(
                    color: AppColors.errorColor,
                    fontSize: 10,
                    fontFamily: 'medium',
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
