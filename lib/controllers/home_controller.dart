import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

import '../controllers/auth_controller.dart';
import '../models/parking_feature_model.dart';
import '../models/parking_model.dart';
import '../models/parking_type_model.dart';
import '../services/api_endpoints.dart';
import '../services/api_service.dart';
import '../utils/app_utils.dart';
import 'base_controller.dart';

/// Home controller for managing home screen state
/// Handles parking locations, search, and map functionality
class HomeController extends BaseController {
  // Observable states
  final parkingLocations = <ParkingModel>[].obs;
  final searchQuery = ''.obs;
  final selectedParkingType = 'all'.obs; // 'all', 'covered', 'open'

  // New observables
  final parkingFeatures = <ParkingFeature>[].obs;
  final parkingTypes = <ParkingType>[].obs;

  // Filter states
  final maxPrice = Rxn<double>();
  final selectedFeatures = <String>{}.obs;

  // Map related
  final currentLatitude = 0.0.obs;
  final currentLongitude = 0.0.obs;

  // Location permission
  final locationPermissionGranted = false.obs;
  bool _locationDialogShown = false;

  @override
  void onInit() {
    super.onInit();
    // fetchParkingLocations();
    checkLocationPermission();
    fetchParkingFeatures();
    fetchParkingTypes();
  }

  /// Check if location permission is already granted
  Future<bool> checkLocationPermission() async {
    final status = await Permission.locationWhenInUse.status;
    locationPermissionGranted.value = status.isGranted;
    if (status.isGranted) {
      await getCurrentLocationAndSave();
    }
    return status.isGranted;
  }

  /// Returns true if we should show the custom dialog (only once per session)
  Future<bool> shouldShowLocationDialog() async {
    // Don't show again if already shown this session
    if (_locationDialogShown) return false;

    final status = await Permission.locationWhenInUse.status;
    if (status.isGranted) {
      locationPermissionGranted.value = true;
      await getCurrentLocationAndSave();
      return false;
    }
    // Permanently denied — don't show our dialog, fallback UI has settings button
    if (status.isPermanentlyDenied) {
      return false;
    }
    // First time or denied (not permanently) — show dialog once
    return true;
  }

  /// Request location permission from the system
  /// Returns the granted status
  Future<bool> requestLocationPermission() async {
    final status = await Permission.locationWhenInUse.request();

    if (status.isGranted) {
      locationPermissionGranted.value = true;
      AppUtils.showSuccess('Location access granted');
      await getCurrentLocationAndSave();
      return true;
    }

    if (status.isPermanentlyDenied) {
      locationPermissionGranted.value = false;
      _showSettingsPrompt();
      return false;
    }

    // Denied
    _locationDialogShown = true;
    locationPermissionGranted.value = false;
    AppUtils.showWarning(
      'Location denied. You can enable it later from settings.',
    );
    return false;
  }

  /// Handle when user taps "Deny" on the custom dialog
  void onLocationDenied() {
    _locationDialogShown = true;
    locationPermissionGranted.value = false;
  }

  /// Re-check permission (called when app resumes from background/settings)
  Future<void> recheckLocationPermission() async {
    final status = await Permission.locationWhenInUse.status;

    if (status.isGranted) {
      // Permission is fully granted
      if (!locationPermissionGranted.value) {
        locationPermissionGranted.value = true;
        await getCurrentLocationAndSave();
      }
      return;
    }

    // "Ask Every Time" on iOS reports as isDenied (not permanently).
    // Re-request so iOS shows its native prompt.
    if (status.isDenied) {
      final newStatus = await Permission.locationWhenInUse.request();
      locationPermissionGranted.value = newStatus.isGranted;
      if (newStatus.isGranted) {
        await getCurrentLocationAndSave();
      }
      return;
    }

    // Permanently denied — keep fallback UI, user needs to change in settings
    locationPermissionGranted.value = false;
  }

  /// Open app settings — exposed for the fallback UI button
  Future<void> openLocationSettings() async {
    await openAppSettings();
  }

  /// Open app settings for permanently denied case
  void _showSettingsPrompt() {
    AppUtils.showWarning(
      'Location permission is permanently denied. Please enable it from app settings.',
    );
    openAppSettings();
  }

  /// Get current location and save to backend
  Future<void> getCurrentLocationAndSave() async {
    try {
      // 1. Get position
      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      // Update local state
      updateLocation(position.latitude, position.longitude);

      // 2. Get address
      final placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      String address = '';
      if (placemarks.isNotEmpty) {
        final place = placemarks.first;
        // Construct address: Name, SubLocality, Locality
        final components = <String>[];
        if (place.name != null && place.name!.isNotEmpty) {
          components.add(place.name!);
        }
        if (place.subLocality != null && place.subLocality!.isNotEmpty) {
          components.add(place.subLocality!);
        }
        if (place.locality != null && place.locality!.isNotEmpty) {
          components.add(place.locality!);
        }

        address = components.join(', ');
      }

      // 3. Save to backend
      if (address.isNotEmpty) {
        final authController = Get.find<AuthController>();
        await authController.updateLocation(
          latitude: position.latitude,
          longitude: position.longitude,
          address: address,
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error getting location: $e');
      }
    }
  }

  /// Fetch parking locations from API
  Future<void> fetchParkingLocations() async {
    final data = await handleResult(() async {
      final api = Get.find<ApiService>();
      return api.get<List<ParkingModel>>(
        ApiEndpoints.parkingLocations,
        fromJson: (json) => ((json as Map<String, dynamic>)['data'] as List)
            .map((e) => ParkingModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
    });

    if (data != null) {
      parkingLocations.value = data;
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
      parkingFeatures.value = data;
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
      parkingTypes.value = data;
    }
  }

  /// Search parking locations
  void searchParking(String query) {
    searchQuery.value = query;
    // Filter locally or call API
    if (query.isEmpty) {
      fetchParkingLocations();
    } else {
      // TODO: Implement search API call
    }
  }

  /// Filter by parking type
  void filterByType(String type) {
    selectedParkingType.value = type;
  }

  /// Apply filters from bottom sheet
  void applyFilters({double? price, Set<String>? features}) {
    if (price != null) {
      maxPrice.value = price;
    }
    if (features != null) {
      selectedFeatures.assignAll(features);
    }
  }

  /// Clear all filters
  void clearFilters() {
    maxPrice.value = null;
    selectedFeatures.clear();
    selectedParkingType.value = 'all';
  }

  /// Get filtered parking list
  List<ParkingModel> get filteredParkings {
    var list = parkingLocations.toList();

    // Apply type filter
    if (selectedParkingType.value != 'all') {
      // TODO: Filter logic based on parking type
    }

    // Apply max price filter
    if (maxPrice.value != null) {
      list = list
          .where(
            (p) => p.pricePerHour != null && p.pricePerHour! <= maxPrice.value!,
          )
          .toList();
    }

    // Apply search filter
    if (searchQuery.value.isNotEmpty) {
      list = list
          .where(
            (p) =>
                (p.name?.toLowerCase().contains(
                      searchQuery.value.toLowerCase(),
                    ) ??
                    false) ||
                (p.address?.toLowerCase().contains(
                      searchQuery.value.toLowerCase(),
                    ) ??
                    false),
          )
          .toList();
    }

    return list;
  }

  /// Update current location
  void updateLocation(double lat, double lng) {
    currentLatitude.value = lat;
    currentLongitude.value = lng;
  }

  /// Refresh data
  Future<void> refreshData() async {
    await fetchParkingLocations();
  }
}
