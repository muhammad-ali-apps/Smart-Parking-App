import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../views/constants/app_colors.dart';

import '../views/constants/app_icons.dart';
import '../views/constants/text_styles/app_subtitle_text.dart';

class CustomTimePicker extends StatefulWidget {
  const CustomTimePicker({
    super.key,
    this.hintText,
    this.showIcon = true,
    this.label,
  });
  final String? hintText;
  final String? label;
  final bool showIcon;

  @override
  State<CustomTimePicker> createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  TimeOfDay? _selectedTime;

  Future<void> _pickTime(BuildContext context) async {
    final pickedTime = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
      useRootNavigator: true,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData(
            fontFamily: 'semi-bold',
            colorScheme: ColorScheme.light(
              primary: AppColors.primaryColor,
              onPrimary: AppColors.secondaryColor,
              onSurface: AppColors.primaryColor,
              surface: AppColors.scaffoldColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime != null) {
      setState(() {
        _selectedTime = pickedTime;
      });
    }
  }

  String _formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final dateTime = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );
    return DateFormat('hh:mm a').format(dateTime);
  }

  @override
  Widget build(BuildContext context) {
    final bool hasTime = _selectedTime != null;

    final formattedTime = hasTime
        ? _formatTime(_selectedTime!)
        : (widget.hintText ?? '00:00 PM');

    return GestureDetector(
      onTap: () => _pickTime(context),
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
                  text: formattedTime,
                  color: Colors.black,
                  fontFam: hasTime ? 'semi-bold' : 'regular',
                  fontSize: 14,
                ),
              ),
            ),
            if (widget.showIcon) Image.asset(AppIcons.timerIcon, scale: 4),
          ],
        ),
      ),
    );
  }
}
