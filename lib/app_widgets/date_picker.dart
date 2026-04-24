import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../views/constants/app_colors.dart';

import '../views/constants/app_icons.dart';
import '../views/constants/text_styles/app_subtitle_text.dart';

class CustomDatePicker extends StatefulWidget {
  const CustomDatePicker({
    super.key,
    this.hintText,
    this.showIcon = false,
    this.allowPastDates = false,
    this.label,
  });
  final String? hintText;
  final String? label;
  final bool showIcon;
  final bool allowPastDates;

  @override
  State<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  DateTime? _selectedDate;

  Future<void> _pickDate(BuildContext context) async {
    final DateTime firstDate = widget.allowPastDates
        ? DateTime(1900)
        : DateTime.now();

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: firstDate,
      lastDate: DateTime(2100),
      initialEntryMode: DatePickerEntryMode.calendarOnly,
      useRootNavigator: true,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData(
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor,
              onPrimary: AppColors.secondaryColor,
              onSurface: AppColors.primaryColor,
              surface: AppColors.scaffoldColor,
            ),
            textTheme: const TextTheme(
              titleLarge: TextStyle(
                fontFamily: 'bold',
                fontSize: 18,
                color: Colors.white,
              ),
              bodyLarge: TextStyle(
                fontSize: 16,
                fontFamily: 'medium',
                color: Colors.white,
              ),
              labelSmall: TextStyle(
                fontSize: 14,
                fontFamily: 'regular',
                color: Colors.white70,
              ),
              headlineLarge: TextStyle(
                fontSize: 26,
                fontFamily: 'semi-bold',
                color: Colors.white70,
              ),
              labelLarge: TextStyle(
                fontSize: 15,
                fontFamily: 'semi-bold',
                color: Colors.white70,
              ),
            ),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 350, maxHeight: 520),
              child: MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(size: const Size(350, 500)),
                child: child!,
              ),
            ),
          ),
        );
      },
    );

    if (pickedDate != null) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool hasDate = _selectedDate != null;
    final formattedDate = hasDate
        ? DateFormat('dd/MM/yyyy').format(_selectedDate!)
        : (widget.hintText ?? 'dd/mm/yy');

    return GestureDetector(
      onTap: () => _pickDate(context),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(60),
          border: Border.all(color: Colors.black.withAlpha(20)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 3.0),
                child: AppSubtitleText(
                  text: formattedDate,
                  color: Colors.black,
                  fontFam: hasDate ? 'semi-bold' : 'regular',
                  fontSize: 14,
                ),
              ),
            ),
            Image.asset(AppIcons.calendarIcon, scale: 4),
          ],
        ),
      ),
    );
  }
}
