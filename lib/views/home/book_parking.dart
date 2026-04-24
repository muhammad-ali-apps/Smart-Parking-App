import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/custom_column.dart';
import '../../app_widgets/custom_time_picker.dart';
import '../../app_widgets/date_picker.dart';
import '../../app_widgets/text_fields/custom_text_field.dart';
import '../constants/appButtons/app_button.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/semi_bold_text.dart';
import 'book_parking_payment.dart';

class BookParking extends StatefulWidget {
  const BookParking({super.key, this.forFastParking});

  final bool? forFastParking;

  @override
  State<BookParking> createState() => _BookParkingState();
}

class _BookParkingState extends State<BookParking> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBarr(
        title: widget.forFastParking == true ? 'Fast Parking' : 'Book Parking',
      ),
      body: DelayedDisplay(
        slidingBeginOffset: const Offset(0, 0),
        child: CustomColumn(
          children: [
            const AppSubtitleText(
              text: 'Enter the following details to book parking',
            ),
            const Gap(20),
            const SemiBoldText(text: 'Start Time:'),
            const Row(
              children: [
                Expanded(child: CustomDatePicker()),
                Gap(8),
                Expanded(child: CustomTimePicker(hintText: '00:00 PM')),
              ],
            ),
            spacing(),
            const SemiBoldText(text: 'End Time:'),
            const Gap(4),
            const Row(
              children: [
                Expanded(child: CustomDatePicker()),
                Gap(8),
                Expanded(child: CustomTimePicker(hintText: '00:00 PM')),
              ],
            ),
            spacing(),
            const CustomTextField(
              fieldName: 'Vehicle Model:',
              hintText: 'Enter your vehicle’s model',
              textCapitalization: TextCapitalization.characters,
            ),
            spacing(),

            const CustomTextField(
              hintText: 'Enter your vehicle’s color',
              fieldName: 'Vehicle Color:',
              textCapitalization: TextCapitalization.words,
            ),
            spacing(),

            const CustomTextField(
              hintText: 'Enter your vehicle’s Reg No ',
              fieldName: 'Vehicle Registration Number:',
              textCapitalization: TextCapitalization.characters,
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20.0),
        child: CustomButton(
          text: 'Continue',
          onTap: () {
            Get.to(BookParkingPayment.new);
          },
        ),
      ),
    );
  }

  Widget spacing() {
    return const Gap(15);
  }
}
