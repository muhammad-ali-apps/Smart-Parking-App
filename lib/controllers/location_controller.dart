import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:gal/gal.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';

import '../app_widgets/alert_box/custom_alert_dialog.dart';
import '../app_widgets/driver_side_bottombar/driver_side_bottombar.dart';
import '../models/parking_feature_model.dart';
import '../models/parking_image_model.dart';
import '../models/parking_location_model.dart';
import '../models/parking_type_model.dart';
import '../models/place_suggestion_model.dart';
import '../services/api_endpoints.dart';
import '../services/api_service.dart';
import '../utils/app_utils.dart';
import '../utils/storage_service.dart';
import '../views/constants/app_icons.dart';
import '../views/constants/global_vars.dart';
import 'base_controller.dart';

/// Controller for Add/Edit Location screen
/// Handles images, form fields, features, schedule, and fetching locations
class LocationController extends BaseController {
  // ── Parking Locations List (for LocationsScreen) ──
  final parkingLocations = <ParkingLocationModel>[].obs;
  final _currentPage = 1.obs;
  int _lastPage = 1;
  final isFirstLoad = true.obs;
  final isLoadingMore = false.obs;

  static const String _cacheKey = 'cached_parking_locations';

  @override
  void onInit() {
    super.onInit();
    _loadCachedLocations();
    fetchParkingLocations();
    fetchParkingFeatures();
    fetchParkingTypes();
  }

  /// Load cached locations from GetStorage for offline-first
  void _loadCachedLocations() {
    final box = GetStorage();
    final cached = box.read<List<dynamic>>(_cacheKey);
    if (cached != null && cached.isNotEmpty) {
      parkingLocations.assignAll(
        cached
            .map(
              (e) => ParkingLocationModel.fromCacheJson(
                Map<String, dynamic>.from(e as Map),
              ),
            )
            .toList(),
      );
      // Skip shimmer if we have cached data
      isFirstLoad.value = false;
    }
  }

  /// Save locations to GetStorage cache
  void _cacheLocations() {
    final box = GetStorage();
    box.write(_cacheKey, parkingLocations.map((e) => e.toJson()).toList());
  }

  /// Fetch parking locations from API with pagination
  Future<void> fetchParkingLocations({bool refresh = false}) async {
    if (refresh) {
      _currentPage.value = 1;
      _lastPage = 1;
    }

    final page = _currentPage.value;
    if (page > _lastPage && !refresh) return;

    final api = Get.find<ApiService>();
    final data = await handleResult(
      () => api.get(
        '${ApiEndpoints.getParkingLocations}?page=$page&my_locations=1',
      ),
      showLoadingState: false,
      showErrorSnackbar: parkingLocations.isEmpty,
    );

    if (data != null && data is Map<String, dynamic>) {
      final paginatedData = data['data'] as Map<String, dynamic>?;
      if (paginatedData != null) {
        final items = (paginatedData['data'] as List? ?? [])
            .map(
              (e) => ParkingLocationModel.fromJson(
                Map<String, dynamic>.from(e as Map),
              ),
            )
            .toList();

        _lastPage = paginatedData['last_page'] as int? ?? 1;

        if (refresh || page == 1) {
          parkingLocations.assignAll(items);
        } else {
          parkingLocations.addAll(items);
        }

        _cacheLocations();
      }
    }

    isFirstLoad.value = false;
    isLoadingMore.value = false;
  }

  /// Pull-to-refresh handler for SmartRefresher
  Future<void> onRefresh() async {
    await fetchParkingLocations(refresh: true);
  }

  /// Load-more handler for SmartRefresher
  Future<void> onLoadMore() async {
    if (_currentPage.value >= _lastPage) return;
    isLoadingMore.value = true;
    _currentPage.value++;
    await fetchParkingLocations();
  }

  /// Whether there are more pages available
  bool get hasMorePages => _currentPage.value < _lastPage;

  // ── Images ──
  final selectedImages = <File>[].obs;
  final ImagePicker _picker = ImagePicker();

  // ── Edit-specific state ──
  int? editingLocationId;
  final existingNetworkImages = <ParkingImageModel>[].obs;
  final removedImageIds = <int>[].obs;

  // ── Form Key ──
  final addLocationFormKey = GlobalKey<FormState>();

  // ── Field Keys (for scroll-to-error) ──
  final locationNameFieldKey = GlobalKey();
  final addressFieldKey = GlobalKey();
  final priceFieldKey = GlobalKey();
  final scheduleSectionKey = GlobalKey();

  // ── Schedule Mode ──
  final isFullTime = true.obs;
  final showScheduleValidationError = false.obs;

  /// Pick multiple images from gallery and append them
  Future<void> addImages() async {
    final List<XFile> images = await _picker.pickMultiImage();
    if (images.isNotEmpty) {
      selectedImages.addAll(images.map((img) => File(img.path)));
    }
  }

  /// Remove image at given index
  void deleteImage(int index) {
    if (index >= 0 && index < selectedImages.length) {
      selectedImages.removeAt(index);
    }
  }

  /// Remove an existing network image and track its ID for removal
  void removeExistingImage(int index) {
    if (index >= 0 && index < existingNetworkImages.length) {
      final image = existingNetworkImages[index];
      if (image.id != null) {
        removedImageIds.add(image.id!);
      }
      existingNetworkImages.removeAt(index);
    }
  }

  // ── Text Controllers ──
  final locationNameController = TextEditingController();
  final addressController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final parkingSpotController = TextEditingController();

  // ── Address / Location ──
  final selectedLatitude = Rxn<double>();
  final selectedLongitude = Rxn<double>();

  /// Called when user selects a Google Places suggestion
  void onAddressSelected(PlaceDetails details) {
    addressController.text = details.formattedAddress;
    selectedLatitude.value = details.latitude;
    selectedLongitude.value = details.longitude;
  }

  // ── Parking Spots ──
  final parkingSpots = <String>[].obs;

  /// Add a parking spot from the text field
  void addParkingSpot() {
    final spot = parkingSpotController.text.trim();
    if (spot.isNotEmpty) {
      parkingSpots.add(spot);
      parkingSpotController.clear();
    }
  }

  /// Remove a parking spot at given index
  void removeParkingSpot(int index) {
    if (index >= 0 && index < parkingSpots.length) {
      parkingSpots.removeAt(index);
    }
  }

  // ── Parking Data ──
  final parkingFeatures = <ParkingFeature>[].obs;
  final parkingTypes = <ParkingType>[].obs;

  // ── Selections ──
  final selectedParkingType = Rxn<String>();
  final selectedFeatureIds = <int>{}.obs;

  void setParkingType(String? value) {
    selectedParkingType.value = value;
  }

  void toggleFeature(int id) {
    if (selectedFeatureIds.contains(id)) {
      selectedFeatureIds.remove(id);
    } else {
      selectedFeatureIds.add(id);
    }
  }

  /// Fetch parking features from API
  Future<void> fetchParkingFeatures() async {
    final data = await handleResult(() async {
      final api = Get.find<ApiService>();
      return api.get<List<ParkingFeature>>(
        ApiEndpoints.parkingLocationFeatures,
        fromJson: (json) =>
            (((json as Map<String, dynamic>)['data']
                        as Map<String, dynamic>)['features']
                    as List)
                .map((e) => ParkingFeature.fromJson(e as Map<String, dynamic>))
                .toList(),
      );
    });

    if (data != null) {
      parkingFeatures.assignAll(data);
    }
  }

  /// Fetch parking types from API
  Future<void> fetchParkingTypes() async {
    final data = await handleResult(() async {
      final api = Get.find<ApiService>();
      return api.get<List<ParkingType>>(
        ApiEndpoints.parkingLocationTypes,
        fromJson: (json) => ((json as Map<String, dynamic>)['data'] as List)
            .map((e) => ParkingType.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
    });

    if (data != null) {
      parkingTypes.assignAll(data);
    }
  }

  // ── Schedule ──
  final schedule = <String, Map<String, String>>{
    'Mon': {'open': '00:00 PM/AM', 'close': '00:00 PM/AM'},
    'Tue': {'open': '00:00 PM/AM', 'close': '00:00 PM/AM'},
    'Wed': {'open': '00:00 PM/AM', 'close': '00:00 PM/AM'},
    'Thu': {'open': '00:00 PM/AM', 'close': '00:00 PM/AM'},
    'Fri': {'open': '00:00 PM/AM', 'close': '00:00 PM/AM'},
    'Sat': {'open': '00:00 PM/AM', 'close': '00:00 PM/AM'},
    'Sun': {'open': '00:00 PM/AM', 'close': '00:00 PM/AM'},
  }.obs;

  final String defaultOpenTime = '00:00 PM/AM';
  final String defaultCloseTime = '00:00 PM/AM';

  /// Tracks which schedule fields the user has explicitly interacted with
  final touchedScheduleFields = <String>{}.obs;

  /// Check if a schedule field has been touched by the user
  bool isScheduleFieldTouched(String day, String type) {
    return touchedScheduleFields.contains('${day}_$type');
  }

  /// Format TimeOfDay as "h:mm am/pm" to match API's "H:i a" format
  String _formatTimeOfDay(TimeOfDay time) {
    final hour = (time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod)
        .toString()
        .padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '$hour:$minute $period';
  }

  /// Parse "h:mm am/pm" string to TimeOfDay for comparison
  TimeOfDay _parseTime(String timeStr) {
    final parts = timeStr.trim().split(' ');
    final timeParts = parts[0].split(':');
    int hour = int.parse(timeParts[0]);
    final minute = int.parse(timeParts[1]);
    final isPM = parts[1].toLowerCase() == 'pm';

    if (isPM && hour != 12) hour += 12;
    if (!isPM && hour == 12) hour = 0;

    return TimeOfDay(hour: hour, minute: minute);
  }

  /// Compare two time strings, returns true if end is after start
  bool _isEndAfterStart(String startStr, String endStr) {
    final start = _parseTime(startStr);
    final end = _parseTime(endStr);
    return (end.hour * 60 + end.minute) > (start.hour * 60 + start.minute);
  }

  /// Open time picker (12-hour AM/PM) and update schedule for given day + type
  Future<void> selectTime(BuildContext context, String day, String type) async {
    // Dismiss keyboard before opening time picker
    FocusManager.instance.primaryFocus?.unfocus();

    // Parse current value as initial time
    final currentTime = _parseTime(schedule[day]![type]!);

    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: currentTime,
      initialEntryMode: TimePickerEntryMode.dialOnly,
      builder: (context, child) {
        // Force 12-hour AM/PM format regardless of device locale
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: false),
          child: Theme(
            data: Theme.of(context).copyWith(
              timePickerTheme: TimePickerThemeData(
                backgroundColor: Colors.white,
                hourMinuteShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                hourMinuteColor: WidgetStateColor.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return const Color(0xFF1EC4C4);
                  }
                  return Colors.grey.shade200;
                }),
                hourMinuteTextColor: WidgetStateColor.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return Colors.white;
                  }
                  return Colors.black;
                }),
                dayPeriodColor: WidgetStateColor.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return const Color(0xFF1EC4C4);
                  }
                  return Colors.grey.shade200;
                }),
                dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
                  if (states.contains(WidgetState.selected)) {
                    return Colors.white;
                  }
                  return Colors.black;
                }),
                dialHandColor: const Color(0xFF1EC4C4),
                dialBackgroundColor: Colors.grey.shade100,
                entryModeIconColor: const Color(0xFF1EC4C4),
              ),
              colorScheme: Theme.of(
                context,
              ).colorScheme.copyWith(primary: const Color(0xFF1EC4C4)),
            ),
            child: child!,
          ),
        );
      },
    );

    if (picked != null) {
      if (!context.mounted) return;
      final formattedTime = _formatTimeOfDay(picked);
      final updatedDay = Map<String, String>.from(schedule[day]!);

      // Validate: close time must be after open time
      // Skip validation if the other field hasn't been touched yet
      if (type == 'close' && isScheduleFieldTouched(day, 'open')) {
        if (!_isEndAfterStart(updatedDay['open']!, formattedTime)) {
          AppUtils.showError('End time must be after start time');
          return;
        }
      } else if (type == 'open' && isScheduleFieldTouched(day, 'close')) {
        if (!_isEndAfterStart(formattedTime, updatedDay['close']!)) {
          AppUtils.showError('Start time must be before end time');
          return;
        }
      }

      updatedDay[type] = formattedTime;
      schedule[day] = updatedDay;
      touchedScheduleFields.add('${day}_$type');
      showScheduleValidationError.value = false;
      schedule.refresh();
    }
  }

  void setScheduleMode(bool fullTime) {
    isFullTime.value = fullTime;
    if (fullTime) {
      showScheduleValidationError.value = false;
    }
  }

  /// Get the selected parking type ID from the parking types list
  int? get _selectedParkingTypeId {
    if (selectedParkingType.value == null) return null;
    final type = parkingTypes.firstWhereOrNull(
      (t) => t.name == selectedParkingType.value,
    );
    return type?.id;
  }

  /// Scroll to the first field that has a validation error
  void _scrollToFirstError() {
    final fieldChecks = <(bool hasError, GlobalKey key)>[
      (
        locationNameController.text.trim().isEmpty ||
            locationNameController.text.trim().length < 2,
        locationNameFieldKey,
      ),
      (addressController.text.trim().isEmpty, addressFieldKey),
      (
        priceController.text.trim().isEmpty ||
            (double.tryParse(priceController.text.trim()) ?? 0) <= 0,
        priceFieldKey,
      ),
    ];

    for (final (hasError, key) in fieldChecks) {
      if (hasError && key.currentContext != null) {
        Scrollable.ensureVisible(
          key.currentContext!,
          alignment: 0.3,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        );
        break;
      }
    }

    if (showScheduleValidationError.value &&
        scheduleSectionKey.currentContext != null) {
      Scrollable.ensureVisible(
        scheduleSectionKey.currentContext!,
        alignment: 0.3,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  /// Validate required fields and submit the add parking location API
  /// Returns the new location model on success, null on failure
  Future<ParkingLocationModel?> addParkingLocation() async {
    // ── Validate form fields (location name, address, price) ──
    if (!addLocationFormKey.currentState!.validate()) {
      _scrollToFirstError();
      return null;
    }

    // ── Validate parking type (dropdown, not covered by Form) ──
    final parkingTypeId = _selectedParkingTypeId;
    if (parkingTypeId == null) {
      AppUtils.showError('Please select a Parking Type');
      return null;
    }

    final locationName = locationNameController.text.trim();
    final address = addressController.text.trim();
    final pricePerHour = priceController.text.trim();

    // ── Build fields map ──
    final fields = <String, String>{
      'location_name': locationName,
      'parking_location_type_id': parkingTypeId.toString(),
      'address': address,
      'price_per_hour': pricePerHour,
    };

    // Optional: latitude & longitude
    if (selectedLatitude.value != null) {
      fields['latitude'] = selectedLatitude.value.toString();
    }
    if (selectedLongitude.value != null) {
      fields['longitude'] = selectedLongitude.value.toString();
    }

    // Optional: description
    final description = descriptionController.text.trim();
    if (description.isNotEmpty) {
      fields['description'] = description;
    }

    // Optional: location_feature_ids
    if (selectedFeatureIds.isNotEmpty) {
      fields['location_feature_ids'] = jsonEncode(selectedFeatureIds.toList());
    }

    // Optional: schedules — only include days the user actually touched
    if (!isFullTime.value) {
      final scheduleList = <Map<String, String>>[];
      bool hasIncompleteDay = false;

      for (final entry in schedule.entries) {
        final openTouched = touchedScheduleFields.contains('${entry.key}_open');
        final closeTouched = touchedScheduleFields.contains(
          '${entry.key}_close',
        );

        if (openTouched && closeTouched) {
          scheduleList.add({
            'day': entry.key,
            'start_time': entry.value['open']!,
            'end_time': entry.value['close']!,
          });
        } else if (openTouched || closeTouched) {
          hasIncompleteDay = true;
        }
      }

      if (scheduleList.isEmpty || hasIncompleteDay) {
        showScheduleValidationError.value = true;
        _scrollToFirstError();
        return null;
      }
      fields['schedules'] = jsonEncode(scheduleList);
    }

    // Optional: parking_slots
    if (parkingSpots.isNotEmpty) {
      fields['parking_slots'] = jsonEncode(parkingSpots.toList());
    }

    // ── Collect image file paths ──
    final filePaths = selectedImages.map((file) => file.path).toList();

    // ── Call API ──
    final api = Get.find<ApiService>();
    final data = await handleResult(() async {
      return api.postMultipartWithFiles(
        ApiEndpoints.addParkingLocation,
        fields: fields,
        filePaths: filePaths,
      );
    });

    if (data != null && data is Map<String, dynamic>) {
      final locationData = data['data'] as Map<String, dynamic>?;
      if (locationData != null) {
        return ParkingLocationModel.fromJson(locationData);
      }
    }

    return null;
  }

  /// Download a QR code image from URL and save it to the device gallery
  Future<void> downloadQrCode(String qrUrl) async {
    try {
      AppUtils.showLoading(message: 'Saving QR Code...');

      final dir = await getTemporaryDirectory();
      final filePath =
          '${dir.path}/qr_code_${DateTime.now().millisecondsSinceEpoch}.png';

      await Dio().download(qrUrl, filePath);
      await Gal.putImage(filePath);

      AppUtils.hideLoading();
      AppUtils.showSuccess('QR Code saved to gallery');
    } catch (e) {
      AppUtils.hideLoading();
      AppUtils.showError('Failed to save QR Code');
    }
  }

  /// Submit add parking location with loading overlay + success dialog
  /// Called from the UI — handles everything: loading, API, dialog, navigation
  Future<void> submitAddLocation({required bool fromCustomerSide}) async {
    AppUtils.showLoading(message: 'Adding parking location...');
    final newLocation = await addParkingLocation();
    AppUtils.hideLoading();

    if (newLocation != null) {
      // Add to local list at the top and update cache
      parkingLocations.insert(0, newLocation);
      _cacheLocations();

      await Get.dialog(
        _buildQrSuccessDialog(
          qrImageUrl: newLocation.qrImage,
          onContinue: () {
            clearAllFields();
            if (fromCustomerSide) {
              GlobalVariables.userSide = false;
              Get.find<StorageService>().setUserSide(false);
              Get.offAll(() => const DriverSideBottombar(initialIndex: 0));
            } else {
              Get.offAll(() => const DriverSideBottombar(initialIndex: 2));
            }
          },
        ),
      );
    }
  }

  /// Build the success dialog with QR code image and download button
  Widget _buildQrSuccessDialog({
    required String? qrImageUrl,
    required VoidCallback onContinue,
  }) {
    return CustomAlertDialog(
      img: DialogIcons.successIcon,
      heading: 'Parking Location',
      subHeading:
          'Congratulations! Your parking location has been added successfully.',
      qrImageUrl: qrImageUrl,
      onDownloadQr: qrImageUrl != null
          ? () => downloadQrCode(qrImageUrl)
          : null,
      buttonName: 'Continue',
      onTapped: onContinue,
    );
  }

  // ══════════════════════════════════════════════════════════════
  // ── Edit Location ──
  // ══════════════════════════════════════════════════════════════

  /// Pre-fill all form fields from an existing location for editing
  void prefillForEdit(ParkingLocationModel location) {
    clearAllFields();
    editingLocationId = location.id;

    // Text fields
    locationNameController.text = location.locationName ?? '';
    addressController.text = location.address ?? '';
    descriptionController.text = location.description ?? '';
    priceController.text = location.pricePerHour ?? '';

    // Lat/Lng
    if (location.latitude != null) {
      selectedLatitude.value = double.tryParse(location.latitude!);
    }
    if (location.longitude != null) {
      selectedLongitude.value = double.tryParse(location.longitude!);
    }

    // Parking type
    if (location.locationTypeId != null) {
      final type = parkingTypes.firstWhereOrNull(
        (t) => t.id == location.locationTypeId,
      );
      if (type != null) {
        selectedParkingType.value = type.name;
      }
    } else if (location.locationTypeName != null) {
      selectedParkingType.value = location.locationTypeName;
    }

    // Features
    if (location.featureIds.isNotEmpty) {
      selectedFeatureIds.assignAll(location.featureIds);
    } else {
      // Fallback: match by name
      for (final name in location.featureNames) {
        final feature = parkingFeatures.firstWhereOrNull((f) => f.name == name);
        if (feature?.id != null) {
          selectedFeatureIds.add(feature!.id!);
        }
      }
    }

    // Schedule — pre-fill matching days
    if (location.schedules.isEmpty) {
      isFullTime.value = true;
    } else {
      isFullTime.value = false;
      for (final s in location.schedules) {
        if (schedule.containsKey(s.day)) {
          try {
            final openTime = _formatTimeOfDay(_parseTime(s.startTime));
            final closeTime = _formatTimeOfDay(_parseTime(s.endTime));
            schedule[s.day] = {'open': openTime, 'close': closeTime};
          } catch (e) {
            // Fallback if parsing fails
            schedule[s.day] = {'open': s.startTime, 'close': s.endTime};
          }
          touchedScheduleFields.add('${s.day}_open');
          touchedScheduleFields.add('${s.day}_close');
        }
      }
    }
    schedule.refresh();

    // Parking spots
    parkingSpots.assignAll(
      location.spaces.map((s) => s.spaceNumber).where((n) => n.isNotEmpty),
    );

    // Existing network images
    existingNetworkImages.assignAll(location.images);
  }

  /// Validate and submit the edit parking location API
  Future<bool> editParkingLocation() async {
    // ── Validate form fields ──
    if (!addLocationFormKey.currentState!.validate()) {
      _scrollToFirstError();
      return false;
    }

    // ── Validate parking type ──
    final parkingTypeId = _selectedParkingTypeId;
    if (parkingTypeId == null) {
      AppUtils.showError('Please select a Parking Type');
      return false;
    }

    final locationName = locationNameController.text.trim();
    final address = addressController.text.trim();
    final pricePerHour = priceController.text.trim();

    // ── Build fields map ──
    final fields = <String, String>{
      'parking_location_id': editingLocationId.toString(),
      'location_name': locationName,
      'parking_location_type_id': parkingTypeId.toString(),
      'address': address,
      'price_per_hour': pricePerHour,
    };

    // Optional: latitude & longitude
    if (selectedLatitude.value != null) {
      fields['latitude'] = selectedLatitude.value.toString();
    }
    if (selectedLongitude.value != null) {
      fields['longitude'] = selectedLongitude.value.toString();
    }

    // Optional: description
    final description = descriptionController.text.trim();
    if (description.isNotEmpty) {
      fields['description'] = description;
    }

    // Optional: location_feature_ids
    if (selectedFeatureIds.isNotEmpty) {
      fields['location_feature_ids'] = jsonEncode(selectedFeatureIds.toList());
    }

    // Optional: schedules
    if (!isFullTime.value) {
      final scheduleList = <Map<String, String>>[];
      bool hasIncompleteDay = false;

      for (final entry in schedule.entries) {
        final openTouched = touchedScheduleFields.contains('${entry.key}_open');
        final closeTouched = touchedScheduleFields.contains(
          '${entry.key}_close',
        );

        if (openTouched && closeTouched) {
          scheduleList.add({
            'day': entry.key,
            'start_time': entry.value['open']!,
            'end_time': entry.value['close']!,
          });
        } else if (openTouched || closeTouched) {
          hasIncompleteDay = true;
        }
      }

      if (scheduleList.isEmpty || hasIncompleteDay) {
        showScheduleValidationError.value = true;
        _scrollToFirstError();
        return false;
      }
      fields['schedules'] = jsonEncode(scheduleList);
    }

    // Optional: parking_slots
    if (parkingSpots.isNotEmpty) {
      fields['parking_slots'] = jsonEncode(parkingSpots.toList());
    }

    // Optional: removed_images (comma-separated IDs)
    if (removedImageIds.isNotEmpty) {
      fields['removed_images'] = removedImageIds.join(',');
    }

    // ── Collect only NEW image file paths ──
    final filePaths = selectedImages.map((file) => file.path).toList();

    // ── Call API ──
    final api = Get.find<ApiService>();
    final data = await handleResult(() async {
      return api.postMultipartWithFiles(
        ApiEndpoints.editParkingLocation,
        fields: fields,
        filePaths: filePaths,
      );
    });

    return data != null;
  }

  /// Submit edit parking location with loading overlay + success dialog
  Future<void> submitEditLocation() async {
    AppUtils.showLoading(message: 'Updating parking location...');
    final success = await editParkingLocation();
    AppUtils.hideLoading();

    if (success) {
      await Get.dialog(
        CustomAlertDialog(
          img: DialogIcons.successIcon,
          heading: 'Location Updated',
          subHeading: 'Your parking location has been updated successfully.',
          buttonName: 'Great',
          onTapped: () {
            clearAllFields();
            fetchParkingLocations(refresh: true);
            Get.until((route) => route.isFirst);
            Get.offAll(() => const DriverSideBottombar(initialIndex: 2));
          },
        ),
      );
    }
  }

  /// Update parking location status (Active/Inactive) — Optimistic Update
  Future<bool> updateParkingStatus(int id, bool isActive) async {
    final api = Get.find<ApiService>();
    final statusValue = isActive ? '1' : '0';

    // 1. Optimistic Update: Update local state immediately
    final index = parkingLocations.indexWhere((loc) => loc.id == id);
    if (index == -1) return false;

    final originalLoc = parkingLocations[index];
    final originalStatus = originalLoc.status;

    parkingLocations[index] = ParkingLocationModel.fromCacheJson({
      ...originalLoc.toJson(),
      'status': isActive,
    });
    _cacheLocations();

    // 2. Call API in "background" (no central loading overlay)
    final data = await handleResult(
      () => api.postMultipart(
        ApiEndpoints.updateParkingStatus,
        fields: {'parking_location_id': id.toString(), 'status': statusValue},
      ),
      showLoadingState: false, //snappy UI
      showErrorSnackbar: true, //notify user if sync fails
    );

    // 3. Revert if API fails
    if (data == null) {
      parkingLocations[index] = ParkingLocationModel.fromCacheJson({
        ...originalLoc.toJson(),
        'status': originalStatus,
      });
      _cacheLocations();
      return false;
    }

    return true;
  }

  /// Call the delete parking location API
  Future<bool> deleteParkingLocation(int id) async {
    final api = Get.find<ApiService>();
    final data = await handleResult(
      () => api.postMultipart(
        ApiEndpoints.deleteParkingLocation,
        fields: {'parking_location_id': id.toString()},
      ),
    );
    return data != null;
  }

  /// Submit delete parking location with loading overlay + success dialog
  Future<void> submitDeleteLocation(int id) async {
    AppUtils.showLoading(message: 'Deleting parking location...');
    final success = await deleteParkingLocation(id);
    AppUtils.hideLoading();

    if (success) {
      // Remove from local list and update cache
      parkingLocations.removeWhere((loc) => loc.id == id);
      _cacheLocations();

      await Get.dialog(
        CustomAlertDialog(
          img: DialogIcons.successIcon,
          heading: 'Location Deleted',
          subHeading:
              'Congratulations! Your parking location has been deleted successfully.',
          buttonName: 'Great',
          onTapped: () {
            Get.until((route) => route.isFirst);
            Get.offAll(() => const DriverSideBottombar(initialIndex: 2));
          },
        ),
      );
    }
  }

  /// Clear all form fields, selections, and images
  void clearAllFields() {
    locationNameController.clear();
    addressController.clear();
    descriptionController.clear();
    priceController.clear();
    parkingSpotController.clear();
    selectedImages.clear();
    selectedParkingType.value = null;
    selectedFeatureIds.clear();
    selectedLatitude.value = null;
    selectedLongitude.value = null;
    parkingSpots.clear();
    touchedScheduleFields.clear();
    isFullTime.value = true;
    showScheduleValidationError.value = false;
    // Edit-specific state
    editingLocationId = null;
    existingNetworkImages.clear();
    removedImageIds.clear();
    // Reset schedule to defaults
    for (final day in schedule.keys) {
      schedule[day] = {'open': defaultOpenTime, 'close': defaultCloseTime};
    }
    schedule.refresh();
    addLocationFormKey.currentState?.reset();
  }

  // ── Cleanup ──
  @override
  void onClose() {
    locationNameController.dispose();
    addressController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    parkingSpotController.dispose();
    super.onClose();
  }
}
