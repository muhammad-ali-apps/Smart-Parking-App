import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../views/constants/app_colors.dart';
import '../../views/constants/text_styles/app_subtitle_text.dart';
import '../../views/constants/text_styles/medium_text.dart';
import '../../views/constants/text_styles/semi_bold_text.dart';
import '../custom_buttons/custom_multipurpose_container.dart';

class BookingTileDriverSide extends StatelessWidget {
  const BookingTileDriverSide({
    super.key,
    required this.userName,
    required this.userImageUrl,
    required this.timeRange,
    required this.duration,
    required this.assignedSpace,
    required this.totalBill,
    this.isActive = false,
    required this.isCompleted,
    required this.isCancelled,
    this.forBookings,
    this.isUpcoming,
  });
  final String userName;
  final String userImageUrl;
  final String timeRange;
  final String duration;
  final String assignedSpace;
  final String totalBill;
  final bool isActive;
  final bool isCompleted;
  final bool isCancelled;
  final bool? forBookings;
  final bool? isUpcoming;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.15),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 17),
          _buildBottomInfo(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundImage: NetworkImage(userImageUrl),
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: SemiBoldText(
                      text: userName,
                      maxLines: 1,
                      height: 1.1,
                      fontSize: 17,
                    ),
                  ),
                  const Gap(8),
                  isActive
                      ? CustomMultipurposeContainer(
                          bgColor: AppColors.primaryColor.withAlpha(20),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                              vertical: 4,
                            ),
                            child: MediumText(
                              text: 'Active',
                              color: AppColors.primaryColor,
                              fontSize: 12,
                            ),
                          ),
                        )
                      : Container(),
                  isCompleted
                      ? CustomMultipurposeContainer(
                          bgColor: const Color(0xff34C759).withAlpha(20),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.0,
                              vertical: 4,
                            ),
                            child: MediumText(
                              text: 'Completed',
                              color: Color(0xff34C759),
                              fontSize: 12,
                            ),
                          ),
                        )
                      : Container(),
                  isCancelled
                      ? CustomMultipurposeContainer(
                          bgColor: AppColors.primaryColor.withAlpha(20),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                              vertical: 4,
                            ),
                            child: MediumText(
                              text: 'Upcoming',
                              color: AppColors.primaryColor,
                              fontSize: 12,
                            ),
                          ),
                        )
                      : Container(),
                  isUpcoming == true
                      ? CustomMultipurposeContainer(
                          bgColor: const Color(0xffFF383C).withAlpha(20),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 8.0,
                              vertical: 4,
                            ),
                            child: MediumText(
                              text: 'Cancelled',
                              color: Color(0xffFF383C),
                              fontSize: 12,
                            ),
                          ),
                        )
                      : Container(),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(top: 0.0, left: 46),
                child: _buildTimeInfo(),
              ),
            ],
          ),
        ),

        if (forBookings == true)
          isActive
              ? CustomMultipurposeContainer(
                  borderRad: 15,
                  bgColor: const Color(0xff1EC4C4).withAlpha(20),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: MediumText(
                      text: 'Active',
                      fontSize: 12,
                      color: Color(0xff1EC4C4),
                    ),
                  ),
                )
              : Container(),
        if (forBookings == true)
          isCompleted
              ? CustomMultipurposeContainer(
                  borderRad: 15,
                  bgColor: const Color(0xff34C759).withAlpha(20),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: MediumText(
                      text: 'Completed',
                      fontSize: 12,
                      color: Color(0xff34C759),
                    ),
                  ),
                )
              : Container(),
        if (forBookings == true)
          isCancelled
              ? CustomMultipurposeContainer(
                  borderRad: 15,
                  bgColor: const Color(0xffFF383C).withAlpha(20),
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: MediumText(
                      text: 'Cancelled',
                      fontSize: 12,
                      color: Color(0xffFF383C),
                    ),
                  ),
                )
              : Container(),
      ],
    );
  }

  Widget _buildTimeInfo() {
    return Row(
      children: [
        const Icon(Icons.access_time, size: 22, color: Colors.black),
        const SizedBox(width: 6),
        AppSubtitleText(text: '$timeRange ($duration)', fontSize: 13),
      ],
    );
  }

  Widget _buildBottomInfo() {
    return Row(
      children: [
        Expanded(child: _buildInfoColumn('Assigned Space', assignedSpace)),
        Expanded(child: _buildInfoColumn('Total Bill', totalBill)),
      ],
    );
  }

  Widget _buildInfoColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppSubtitleText(text: label, fontSize: 13),
        const SizedBox(height: 4),
        SemiBoldText(text: value, fontSize: 20),
      ],
    );
  }
}
