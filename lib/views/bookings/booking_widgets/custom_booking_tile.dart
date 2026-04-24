import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../app_widgets/custom_buttons/custom_multipurpose_container.dart';
import '../../../app_widgets/custom_divider.dart';
import '../../constants/app_icons.dart';
import '../../constants/text_styles/app_subtitle_text.dart';
import '../../constants/text_styles/medium_text.dart';
import '../../constants/text_styles/semi_bold_text.dart';

class CustomBookingTile extends StatefulWidget {
  const CustomBookingTile({
    super.key,
    required this.garageName,
    required this.address,
    required this.date,
    required this.timeRange,
    required this.duration,
    required this.parkingSpace,
    required this.totalCost,
    this.forCompletedBookings,
  });
  final String garageName;
  final String address;
  final String date;
  final String timeRange;
  final String duration;
  final String parkingSpace;
  final String totalCost;
  final bool? forCompletedBookings;

  @override
  State<CustomBookingTile> createState() => _CustomBookingTileState();
}

class _CustomBookingTileState extends State<CustomBookingTile> {
  @override
  Widget build(BuildContext context) {
    return CustomMultipurposeContainer(
      borderRad: 20,
      needBorder: true,
      bgColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SemiBoldText(
              text: widget.garageName,
              fontSize: 18,
              maxLines: 2,
              height: 1.2,
            ),
            const Gap(16),
            InfoRow(
              icon: 'assets/app_icons/location.png',
              text: widget.address,
            ),
            const Gap(12),
            InfoRow(icon: AppIcons.calendarIcon, text: widget.date),
            const Gap(12),
            InfoRow(
              icon: AppIcons.timerIcon,
              text: '${widget.timeRange} (${widget.duration})',
            ),
            widget.forCompletedBookings == true
                ? Container()
                : Column(
                    children: [
                      const Gap(15),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF9F9),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const AppSubtitleText(
                                  text: 'Parking Space',
                                  fontSize: 15,
                                ),
                                const Gap(2),
                                SemiBoldText(
                                  text: widget.parkingSpace,
                                  fontSize: 22,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const Gap(10),
                      const CustomDivider(),
                      const Gap(4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const SemiBoldText(text: 'Total Cost', fontSize: 16),
                          SemiBoldText(
                            text: '\$${widget.totalCost}',
                            fontSize: 20,
                          ),
                        ],
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.icon, required this.text});
  final String icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(icon, scale: 4, color: const Color(0xff141B34)),
        const Gap(12),
        Expanded(
          child: MediumText(
            text: text,
            fontSize: 14,
            maxLines: 2,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
