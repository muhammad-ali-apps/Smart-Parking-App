import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../app_widgets/custom_buttons/custom_multipurpose_container.dart';
import '../../app_widgets/custom_divider.dart';
import '../../controllers/location_controller.dart';
import '../../models/parking_location_model.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/bold_text.dart';
import '../constants/text_styles/medium_text.dart';
import '../constants/text_styles/semi_bold_text.dart';
import '../home/parking_location.dart';
import 'edit_location.dart';

class ParkingDetailsDriver extends StatefulWidget {
  const ParkingDetailsDriver({super.key, required this.location});
  final ParkingLocationModel location;

  @override
  State<ParkingDetailsDriver> createState() => _ParkingDetailsDriverState();
}

class _ParkingDetailsDriverState extends State<ParkingDetailsDriver> {
  int selectedImageIndex = 0;
  late bool _isActive;
  late ScrollController _scrollController;
  double _scrollOffset = 0;

  static const double _expandedHeight = 300.0;
  static const double _collapsedBarHeight = kToolbarHeight;

  ParkingLocationModel get loc => widget.location;

  @override
  void initState() {
    super.initState();
    _isActive = loc.status ?? true;
    _scrollController = ScrollController()
      ..addListener(() {
        setState(() {
          _scrollOffset = _scrollController.offset;
        });
      });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Returns 0.0 when fully expanded, 1.0 when fully collapsed
  double get _collapseProgress {
    final maxScroll =
        _expandedHeight -
        _collapsedBarHeight -
        MediaQuery.of(context).padding.top;
    return (_scrollOffset / maxScroll).clamp(0.0, 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(context),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  spacing(),
                  parkingInfo(),
                  spacing(),
                  locationSection(),
                  if (loc.description != null &&
                      loc.description!.isNotEmpty) ...[
                    spacing(),
                    descriptionSection(),
                  ],
                  if (loc.spaces.isNotEmpty) ...[
                    spacing(),
                    parkingSpotsSection(),
                  ],
                  if (loc.featureNames.isNotEmpty) ...[
                    spacing(),
                    featuresSection(),
                  ],
                  if (loc.schedules.isNotEmpty ||
                      loc.scheduleType == 'full_day') ...[
                    spacing(),
                    availabilitySchedule(),
                  ],
                  const Gap(60),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    final images = loc.imageUrls;
    final hasImages = images.isNotEmpty;

    return SliverAppBar(
      expandedHeight: _expandedHeight,
      pinned: true,
      stretch: true,
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      leading: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CircleAvatar(
          backgroundColor: _collapseProgress > 0.8
              ? Colors.transparent
              : Colors.white.withValues(alpha: 0.9),
          child: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: ZoomTapAnimation(
            onTap: () {
              Get.to(() => EditLocationScreen(location: loc));
            },
            child: _collapseProgress > 0.8
                ? CircleAvatar(
                    backgroundColor: Colors.transparent,
                    child: Image.asset(AppIcons.editLocation, scale: 4),
                  )
                : Image.asset(AppIcons.editLocation, scale: 4),
          ),
        ),
      ],
      title: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: _collapseProgress > 0.8 ? 1.0 : 0.0,
        child: Row(
          children: [
            Expanded(
              child: SemiBoldText(
                text: loc.locationName ?? 'Unnamed',
                fontSize: 16,
                maxLines: 1,
              ),
            ),
            const Gap(8),
            Transform.scale(
              scale: 0.7,
              child: Switch(
                padding: const EdgeInsets.all(0),
                value: _isActive,
                onChanged: (value) async {
                  // Optimistic Update
                  setState(() {
                    _isActive = value;
                  });

                  final success = await Get.find<LocationController>()
                      .updateParkingStatus(loc.id!, value);

                  // Revert if sync failed
                  if (!success) {
                    setState(() {
                      _isActive = !value;
                    });
                  }
                },
                trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
                activeThumbColor: Colors.white,
                activeTrackColor: AppColors.secondaryColor,
                inactiveThumbColor: AppColors.secondaryColor,
                inactiveTrackColor: Colors.grey.shade400,
              ),
            ),
          ],
        ),
      ),
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            // Main image
            if (hasImages)
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 400),
                transitionBuilder: (child, animation) {
                  return FadeTransition(opacity: animation, child: child);
                },
                child: SizedBox.expand(
                  key: ValueKey<int>(selectedImageIndex),
                  child: CachedNetworkImage(
                    imageUrl: images[selectedImageIndex],
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: Colors.grey.shade200,
                      child: Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => _imagePlaceholder(),
                  ),
                ),
              )
            else
              _imagePlaceholder(),

            // Bottom gradient for readability
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: 80,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.4),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),

            // Image thumbnails
            if (hasImages && images.length > 1)
              Positioned(
                bottom: 16,
                left: 16,
                right: 16,
                child: SizedBox(
                  height: 40,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: images.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      return imageForList(images[index], index);
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget spacing() {
    return const Gap(16);
  }

  /// Placeholder for when no image is available or image fails to load
  Widget _imagePlaceholder() {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: Colors.grey.shade200,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.local_parking, size: 60, color: Colors.grey.shade400),
          const Gap(8),
          Text(
            'No Image Available',
            style: TextStyle(
              fontSize: 13,
              fontFamily: 'medium',
              color: Colors.grey.shade400,
            ),
          ),
        ],
      ),
    );
  }

  Widget imageForList(String imageUrl, int index) {
    final isSelected = selectedImageIndex == index;

    return GestureDetector(
      onTap: () {
        if (selectedImageIndex != index) {
          setState(() {
            selectedImageIndex = index;
          });
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: 45,
        height: 25,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : Colors.white,
            width: 2,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: CachedNetworkImage(
            imageUrl: imageUrl,
            fit: BoxFit.cover,
            placeholder: (context, url) =>
                Container(color: Colors.grey.shade300),
            errorWidget: (context, url, error) => Container(
              color: Colors.grey.shade300,
              child: Icon(
                Icons.image_not_supported,
                size: 14,
                color: Colors.grey.shade500,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget parkingInfo() {
    final price = loc.pricePerHour ?? '0';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: BoldText(
                          text: loc.locationName ?? 'Unnamed Location',
                          maxLines: 3,
                          height: 1.1,
                          fontSize: 24,
                        ),
                      ),
                      const Gap(10),
                      Transform.scale(
                        scale: 0.8,
                        child: Switch(
                          padding: const EdgeInsets.all(0),
                          value: _isActive,
                          onChanged: (value) async {
                            // Optimistic Update
                            setState(() {
                              _isActive = value;
                            });

                            final success = await Get.find<LocationController>()
                                .updateParkingStatus(loc.id!, value);

                            // Revert if sync failed
                            if (!success) {
                              setState(() {
                                _isActive = !value;
                              });
                            }
                          },
                          trackOutlineColor: WidgetStateProperty.all(
                            Colors.transparent,
                          ),
                          activeThumbColor: Colors.white,
                          activeTrackColor: AppColors.secondaryColor,
                          inactiveThumbColor: AppColors.secondaryColor,
                          inactiveTrackColor: Colors.grey.shade400,
                        ),
                      ),
                    ],
                  ),
                  AppSubtitleText(text: loc.locationTypeName ?? ''),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Image.asset(
                        'assets/app_icons/calendar_icon.png',
                        scale: 4.5,
                      ),
                      const SizedBox(width: 4),
                      MediumText(
                        text: '${loc.completedBookingsCount ?? 0} Bookings',
                        color: AppColors.secondaryColor,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        containerDesign(
          child: Align(
            alignment: Alignment.topLeft,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SemiBoldText(text: '\$$price', fontSize: 30, height: 1),
                    const Gap(8),
                    const AppSubtitleText(text: 'per hour', fontSize: 14),
                  ],
                ),
                CustomMultipurposeContainer(
                  bgColor: _isActive
                      ? AppColors.primaryColor.withAlpha(20)
                      : const Color(0xffFFE9E9),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 8,
                    ),
                    child: MediumText(
                      text: _isActive ? 'Active' : 'Inactive',
                      color: _isActive
                          ? AppColors.primaryColor
                          : const Color(0xffFF383C),
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget containerDesign({required Widget child}) {
    return CustomMultipurposeContainer(
      bgColor: Colors.white,
      needBorder: true,
      borderRad: 20,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15),
        child: child,
      ),
    );
  }

  Widget locationSection() {
    return GestureDetector(
      onTap: () {
        Get.to(ParkingLocation.new);
      },
      child: containerDesign(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SemiBoldText(text: 'Location'),
                  const SizedBox(height: 6),
                  AppSubtitleText(text: loc.address ?? '', fontSize: 14),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget descriptionSection() {
    return containerDesign(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SemiBoldText(text: 'Description'),
          const SizedBox(height: 6),
          AppSubtitleText(
            text: loc.description ?? '',
            fontSize: 14,
            maxLines: 5,
          ),
        ],
      ),
    );
  }

  Widget featuresSection() {
    return containerDesign(
      child: Align(
        alignment: Alignment.topLeft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SemiBoldText(text: 'Features'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: loc.featureNames.map(featureChip).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget featureChip(String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(AppIcons.featuresIcon, scale: 4.1),
        const SizedBox(width: 6),
        AppSubtitleText(text: label, fontSize: 14, color: Colors.black),
      ],
    );
  }

  Widget parkingSpotsSection() {
    const availableColor = Color(0xFF26C6DA);
    const bookedColor = Color(0xFFE53935);

    return containerDesign(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SemiBoldText(text: 'Parking Spots'),
          const SizedBox(height: 12),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: loc.spaces.map((space) {
              final isAvailable = space.isAvailable;
              final color = isAvailable ? availableColor : bookedColor;

              return Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    AppIcons.parkingSpotIcon,
                    width: 28,
                    height: 28,
                    color: color,
                  ),
                  const SizedBox(width: 6),
                  MediumText(
                    text: space.spaceNumber,
                    color: color,
                    fontSize: 16,
                  ),
                ],
              );
            }).toList(),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: bookedColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              const MediumText(
                text: 'Booked',
                fontSize: 13,
                color: Colors.black54,
              ),
              const SizedBox(width: 16),
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: availableColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              const MediumText(
                text: 'Available',
                fontSize: 13,
                color: Colors.black54,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget availabilitySchedule() {
    final schedule = loc.schedules;
    final isFullDay = loc.scheduleType == 'full_day';

    return CustomMultipurposeContainer(
      borderRad: 15,
      needBorder: true,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const SemiBoldText(text: 'Availability Schedule', fontSize: 15),
            const SizedBox(height: 24),
            if (isFullDay)
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppSubtitleText(
                    text: 'Mon - Sun',
                    fontSize: 14,
                    color: AppColors.blackColor,
                  ),
                  SemiBoldText(
                    text: 'Full Day',
                    fontSize: 15,
                    color: AppColors.blackColor,
                  ),
                ],
              )
            else
              ...schedule.asMap().entries.map((entry) {
                final int index = entry.key;
                final item = entry.value;

                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        AppSubtitleText(text: item.day, fontSize: 14),
                        SemiBoldText(
                          text: '${item.startTime} - ${item.endTime}',
                          fontSize: 15,
                        ),
                      ],
                    ),
                    if (index < schedule.length - 1) const CustomDivider(),
                  ],
                );
              }),
          ],
        ),
      ),
    );
  }
}
