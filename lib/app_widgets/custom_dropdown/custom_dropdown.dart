import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:sizer/sizer.dart';

import '../../views/constants/app_colors.dart';
import '../../views/constants/text_styles/semi_bold_text.dart';

class CustomDropDown extends StatefulWidget {
  const CustomDropDown({
    super.key,
    required this.hintText,
    required this.dropDownData,
    this.onChanged,
    this.selectedValueOfDropDown,
    required this.buttonHeading,
  });

  final String hintText;
  final String buttonHeading;
  final List<String> dropDownData;
  final void Function(String?)? onChanged;
  final String? selectedValueOfDropDown;

  @override
  State<CustomDropDown> createState() => _CustomDropDownState();
}

class _CustomDropDownState extends State<CustomDropDown> {
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SemiBoldText(text: widget.buttonHeading),
        const Gap(6),
        Container(
          height: 60,
          width: 90.w,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(35),
            color: Colors.white,
            border: Border.all(color: Colors.black.withValues(alpha: 0.1)),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton2<String>(
              dropdownStyleData: DropdownStyleData(
                maxHeight: 300,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(25),
                  color: AppColors.secondaryColor,
                ),
              ),
              isExpanded: true,
              hint: Row(
                children: [
                  Text(
                    widget.hintText,
                    style: const TextStyle(
                      fontSize: 14,
                      fontFamily: 'medium',
                      color: AppColors.hintTextColor,
                    ),
                  ),
                ],
              ),
              items: widget.dropDownData
                  .map(
                    (String item) => DropdownMenuItem<String>(
                      value: item,
                      child: Text(
                        item,
                        style: TextStyle(
                          color: AppColors.whiteColor,
                          fontSize: 15,
                          fontFamily: 'regular',
                        ),
                      ),
                    ),
                  )
                  .toList(),
              value: widget.selectedValueOfDropDown ?? selectedValue,
              selectedItemBuilder: (context) {
                return widget.dropDownData.map((String item) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontFamily: 'semi-bold',
                        color: AppColors.blackColor,
                        fontSize: 14,
                      ),
                    ),
                  );
                }).toList();
              },
              onChanged: (String? value) {
                setState(() {
                  selectedValue = value;
                });
                if (widget.onChanged != null) {
                  widget.onChanged!(value);
                }
              },

              buttonStyleData: const ButtonStyleData(
                padding: EdgeInsets.symmetric(horizontal: 20),
                height: 37,
                width: 140,
                overlayColor: WidgetStatePropertyAll(Colors.transparent),
              ),
              menuItemStyleData: const MenuItemStyleData(
                height: 35,
                overlayColor: WidgetStatePropertyAll(Colors.transparent),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
