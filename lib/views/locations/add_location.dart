import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../app_widgets/alert_box/custom_alert_dialog.dart';
import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/custom_button.dart';
import '../../app_widgets/custom_buttons/custom_multipurpose_container.dart';
import '../../app_widgets/custom_dropdown/custom_dropdown.dart';
import '../../app_widgets/text_fields/custom_text_field.dart';
import '../../app_widgets/text_fields/google_places_text_field.dart';
import '../../controllers/location_controller.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/custom_validators.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/medium_text.dart';
import '../constants/text_styles/semi_bold_text.dart';

class AddLocationScreen extends StatefulWidget {
  const AddLocationScreen({
    super.key,
    required this.forAddLocation,
    this.fromCustomerSide = false,
  });

  final bool forAddLocation;
  final bool fromCustomerSide;

  @override
  State<AddLocationScreen> createState() => _AddLocationScreenState();
}

class _AddLocationScreenState extends State<AddLocationScreen> {
  late final LocationController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<LocationController>();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarr(
        appBarBackGroundColor: Colors.white,
        title: 'Add Location Screen',
      ),
      body: Form(
        key: controller.addLocationFormKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppSubtitleText(
                  text: widget.forAddLocation == true
                      ? 'Enter the following details to add parking location'
                      : 'Edit the following details of parking location',
                  fontSize: 14,
                ),
                const SizedBox(height: 20),
                const SemiBoldText(text: 'Images:', fontSize: 14),
                const SizedBox(height: 12),
                _buildImagesSection(),
                const Gap(20),
                CustomTextField(
                  key: controller.locationNameFieldKey,
                  hintText: 'Location Name',
                  fieldName: 'Location Name:',
                  controller: controller.locationNameController,
                  validator: CustomValidator.locationName,
                ),
                spacing(),
                Obx(
                  () => CustomDropDown(
                    hintText: 'Choose type e.g., commercial',
                    dropDownData: controller.parkingTypes
                        .map((e) => e.name ?? '')
                        .where((e) => e.isNotEmpty)
                        .toList(),
                    buttonHeading: 'Parking type:',
                    selectedValueOfDropDown:
                        controller.selectedParkingType.value,
                    onChanged: controller.setParkingType,
                  ),
                ),
                spacing(),
                GooglePlacesTextField(
                  key: controller.addressFieldKey,
                  hintText: "Enter location's address",
                  fieldName: 'Address:',
                  controller: controller.addressController,
                  onPlaceSelected: controller.onAddressSelected,
                  validator: CustomValidator.address,
                ),
                spacing(),
                _buildParkingSpotSection(),
                spacing(),
                CustomTextField(
                  hintText: 'Describe your parking space...',
                  fieldName: 'Description:',
                  maxLines: 5,
                  borderRadius: 20,
                  controller: controller.descriptionController,
                ),
                spacing(),
                CustomTextField(
                  key: controller.priceFieldKey,
                  hintText: '0.00',
                  fieldName: 'Price/Hour:',
                  prefixText: '\$',
                  keyboardType: const TextInputType.numberWithOptions(),
                  controller: controller.priceController,
                  validator: CustomValidator.pricePerHour,
                ),
                const SizedBox(height: 18),
                const SemiBoldText(text: 'Features:', fontSize: 14),
                const SizedBox(height: 8),
                _buildFeaturesSection(),
                const SizedBox(height: 18),
                const SemiBoldText(
                  text: 'Availability Schedule:',
                  fontSize: 14,
                ),
                const SizedBox(height: 8),
                _buildScheduleSection(),
                const SizedBox(height: 24),
                _buildActionButtons(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ── Images Section ──
  Widget _buildImagesSection() {
    return CustomMultipurposeContainer(
      bgColor: Colors.white,
      borderRad: 20,
      needBorder: true,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          height: 93,
          child: Obx(
            () => ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: controller.selectedImages.length + 1,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                if (index < controller.selectedImages.length) {
                  return _buildImageBox(index);
                } else {
                  return _buildAddButton();
                }
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageBox(int index) {
    return Stack(
      children: [
        Container(
          width: 93,
          height: 93,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.black12),
            color: Colors.grey.shade200,
            image: DecorationImage(
              image: FileImage(controller.selectedImages[index]),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Positioned(
          top: 4,
          right: 4,
          child: GestureDetector(
            onTap: () => controller.deleteImage(index),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, color: Colors.white, size: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddButton() {
    return GestureDetector(
      onTap: controller.addImages,
      child: Container(
        width: 93,
        height: 93,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.grey.shade200,
        ),
        child: const Center(
          child: Icon(
            Icons.add_circle_outline,
            size: 36,
            color: Colors.black45,
          ),
        ),
      ),
    );
  }

  // ── Features Section ──
  Widget _buildFeaturesSection() {
    return CustomMultipurposeContainer(
      needBorder: true,
      borderRad: 20,
      bgColor: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8.0),
        child: Align(
          alignment: Alignment.topLeft,
          child: Obx(
            () => Wrap(
              spacing: 10,
              runSpacing: 0,
              children: controller.parkingFeatures.map((feature) {
                final id = feature.id;
                if (id == null) return const SizedBox.shrink();
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.40,
                      child: Row(
                        children: [
                          Checkbox(
                            value: controller.selectedFeatureIds.contains(id),
                            onChanged: (value) {
                              controller.toggleFeature(id);
                            },
                            activeColor: AppColors.secondaryColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          Expanded(
                            child: MediumText(
                              text: feature.name ?? '',
                              fontSize: 14,
                              maxLines: 2,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }

  // ── Schedule Section ──
  Widget _buildScheduleSection() {
    return Column(
      key: controller.scheduleSectionKey,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomMultipurposeContainer(
          needBorder: true,
          borderRad: 20,
          bgColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Obx(
              () => Column(
                children: [
                  Transform.translate(
                    offset: const Offset(-12, 0),
                    child: RadioGroup<bool>(
                      groupValue: controller.isFullTime.value,
                      onChanged: (value) =>
                          controller.setScheduleMode(value ?? true),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () => controller.setScheduleMode(true),
                            child: Row(
                              children: [
                                const SizedBox(width: 5),
                                Radio<bool>(
                                  value: true,
                                  toggleable: false,
                                  activeColor: AppColors.primaryColor,
                                  fillColor: WidgetStateProperty.all(
                                    AppColors.primaryColor,
                                  ),
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  visualDensity: VisualDensity.compact,
                                ),
                                const SizedBox(width: 4),
                                const MediumText(
                                  text: 'Full Time',
                                  fontSize: 14,
                                  color: AppColors.blackColor,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 12),
                          GestureDetector(
                            onTap: () => controller.setScheduleMode(false),
                            child: Row(
                              children: [
                                Radio<bool>(
                                  value: false,
                                  toggleable: false,
                                  activeColor: AppColors.primaryColor,
                                  fillColor: WidgetStateProperty.all(
                                    AppColors.primaryColor,
                                  ),
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                  visualDensity: VisualDensity.compact,
                                ),
                                const SizedBox(width: 4),
                                const MediumText(
                                  text: 'Custom Time',
                                  fontSize: 14,
                                  color: AppColors.blackColor,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (controller.isFullTime.value)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MediumText(
                            text: 'Mon - Sun',
                            fontSize: 14,
                            color: AppColors.blackColor,
                          ),
                          SemiBoldText(
                            text: 'Full Day',
                            fontSize: 14,
                            color: AppColors.blackColor,
                          ),
                        ],
                      ),
                    )
                  else
                    ...controller.schedule.entries.map((entry) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 40,
                              child: MediumText(
                                text: entry.key,
                                fontSize: 14,
                                color: Colors.black,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => controller.selectTime(
                                  context,
                                  entry.key,
                                  'open',
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xfff0f0f0),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Center(
                                    child: Text(
                                      entry.value['open']!,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color:
                                            controller.isScheduleFieldTouched(
                                              entry.key,
                                              'open',
                                            )
                                            ? Colors.black
                                            : Colors.black54,
                                        fontFamily:
                                            controller.isScheduleFieldTouched(
                                              entry.key,
                                              'open',
                                            )
                                            ? 'semi-bold'
                                            : 'medium',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            const MediumText(
                              text: '-',
                              fontSize: 14,
                              color: Colors.black,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: GestureDetector(
                                onTap: () => controller.selectTime(
                                  context,
                                  entry.key,
                                  'close',
                                ),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 12,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xfff0f0f0),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Center(
                                    child: Text(
                                      entry.value['close']!,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color:
                                            controller.isScheduleFieldTouched(
                                              entry.key,
                                              'close',
                                            )
                                            ? Colors.black
                                            : Colors.black54,
                                        fontFamily:
                                            controller.isScheduleFieldTouched(
                                              entry.key,
                                              'close',
                                            )
                                            ? 'semi-bold'
                                            : 'medium',
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                ],
              ),
            ),
          ),
        ),
        Obx(() {
          if (controller.showScheduleValidationError.value) {
            return const Padding(
              padding: EdgeInsets.only(top: 8, left: 16),
              child: Text(
                'Please add at least one day\'s start and end time',
                style: TextStyle(color: Colors.red, fontSize: 12),
              ),
            );
          }
          return const SizedBox.shrink();
        }),
      ],
    );
  }

  // ── Action Buttons ──
  Widget _buildActionButtons() {
    if (widget.forAddLocation == true) {
      return Obx(
        () => CustomButton(
          text: controller.isLoading.value
              ? 'Adding...'
              : 'Add Parking Location',
          onTap: controller.isLoading.value
              ? null
              : () => controller.submitAddLocation(
                  fromCustomerSide: widget.fromCustomerSide,
                ),
        ),
      );
    }

    return Column(
      children: [
        CustomButton(
          text: 'Save Parking Location',
          onTap: () {
            Get.back();
          },
        ),
        const SizedBox(height: 12),
        CustomButton(
          text: 'Delete Parking Location',
          buttonColor: Colors.red,
          onTap: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return CustomAlertDialog(
                  horizontalButtons: true,
                  img: DialogIcons.confirmationIcon,
                  heading: 'Confirmation',
                  subHeading:
                      'Are you sure you want to delete this parking location from Park That?',
                  firstHorizButtonText: 'No',
                  firstHorizButtonColor: AppColors.greyColor,
                  firstHorizButtonTextColor: AppColors.blackColor,
                  secondHorizButtonText: 'Yes, Delete',
                  secondHorizButtonTextColor: AppColors.whiteColor,
                  secondHorizButtonColor: AppColors.errorColor,
                  secondHorizButtonOnTap: () {
                    Get.back();
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return CustomAlertDialog(
                          img: DialogIcons.successIcon,
                          heading: 'Location Deleted',
                          subHeading:
                              'Congratulations! Your parking location has been deleted successfully.',
                          buttonName: 'Great',
                          onTapped: () {
                            Get.back();
                            Get.back();
                            Get.back();
                          },
                        );
                      },
                    );
                  },
                );
              },
            );
          },
        ),
      ],
    );
  }

  // ── Parking Spot Section ──
  Widget _buildParkingSpotSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SemiBoldText(text: 'Parking Spot:', fontSize: 14),
        const SizedBox(height: 8),
        Obx(
          () => controller.parkingSpots.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: List.generate(
                      controller.parkingSpots.length,
                      (index) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xfff0f0f0),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            MediumText(
                              text: controller.parkingSpots[index],
                              fontSize: 14,
                              color: Colors.black,
                            ),
                            const SizedBox(width: 6),
                            GestureDetector(
                              onTap: () => controller.removeParkingSpot(index),
                              child: const Icon(
                                Icons.close,
                                size: 16,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: CustomTextField(
                  controller: controller.parkingSpotController,
                  hintText: 'Enter parking spot',
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: controller.addParkingSpot,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(
                      color: AppColors.primaryColor,
                      width: 1.5,
                    ),
                  ),
                  child: MediumText(
                    text: 'Add',
                    fontSize: 16,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 4),
        const Padding(
          padding: EdgeInsets.only(left: 16),
          child: MediumText(
            text: 'e.g. A1, B1',
            fontSize: 12,
            color: AppColors.hintTextColor,
          ),
        ),
      ],
    );
  }

  Widget spacing() {
    return const Gap(20);
  }
}
