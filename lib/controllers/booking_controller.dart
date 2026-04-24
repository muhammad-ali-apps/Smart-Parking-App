import 'package:get/get.dart';

import '../models/booking_model.dart';
import '../services/api_endpoints.dart';
import '../services/api_service.dart';
import '../utils/app_utils.dart';
import 'base_controller.dart';

/// Booking controller for managing bookings
/// Handles create, cancel, and view booking operations
class BookingController extends BaseController {
  // Observable states
  final activeBookings = <BookingModel>[].obs;
  final bookingHistory = <BookingModel>[].obs;
  final currentBooking = Rxn<BookingModel>();

  // Booking form states
  final selectedDate = Rxn<DateTime>();
  final selectedStartTime = Rxn<DateTime>();
  final selectedEndTime = Rxn<DateTime>();
  final vehicleNumber = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchActiveBookings();
    fetchBookingHistory();
  }

  /// Fetch active bookings
  Future<void> fetchActiveBookings() async {
    final data = await handleResult(() async {
      final api = Get.find<ApiService>();
      return api.get<List<BookingModel>>(
        ApiEndpoints.activeBookings,
        fromJson: (json) => ((json as Map<String, dynamic>)['data'] as List)
            .map((e) => BookingModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
    }, showErrorSnackbar: false);

    if (data != null) {
      activeBookings.value = data;
    }
  }

  /// Fetch booking history
  Future<void> fetchBookingHistory() async {
    final data = await handleResult(() async {
      final api = Get.find<ApiService>();
      return api.get<List<BookingModel>>(
        ApiEndpoints.bookingHistory,
        fromJson: (json) => ((json as Map<String, dynamic>)['data'] as List)
            .map((e) => BookingModel.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
    }, showErrorSnackbar: false);

    if (data != null) {
      bookingHistory.value = data;
    }
  }

  /// Create new booking
  Future<bool> createBooking({
    required String parkingId,
    required DateTime startTime,
    required DateTime endTime,
    required String vehicleNo,
  }) async {
    final result = await handleResult(() async {
      final api = Get.find<ApiService>();
      return api.post<BookingModel>(
        ApiEndpoints.createBooking,
        body: {
          'parking_id': parkingId,
          'start_time': startTime.toIso8601String(),
          'end_time': endTime.toIso8601String(),
          'vehicle_number': vehicleNo,
        },
        fromJson: (json) => BookingModel.fromJson(
          (json as Map<String, dynamic>)['data'] as Map<String, dynamic>,
        ),
      );
    });

    if (result != null) {
      await fetchActiveBookings();
      AppUtils.showSuccess('Booking created successfully!');
      return true;
    }
    return false;
  }

  /// Cancel booking
  Future<bool> cancelBooking(String bookingId) async {
    final result = await handleResult(() async {
      final api = Get.find<ApiService>();
      return api.post<bool>(
        '${ApiEndpoints.cancelBooking}/$bookingId',
        fromJson: (_) => true,
      );
    });

    if (result == true) {
      await fetchActiveBookings();
      await fetchBookingHistory();
      AppUtils.showSuccess('Booking cancelled successfully!');
      return true;
    }
    return false;
  }

  /// Set selected date for booking
  void setDate(DateTime date) {
    selectedDate.value = date;
  }

  /// Set start time
  void setStartTime(DateTime time) {
    selectedStartTime.value = time;
  }

  /// Set end time
  void setEndTime(DateTime time) {
    selectedEndTime.value = time;
  }

  /// Set vehicle number
  void setVehicleNumber(String number) {
    vehicleNumber.value = number;
  }

  /// Calculate total amount
  double calculateAmount(double pricePerHour) {
    if (selectedStartTime.value == null || selectedEndTime.value == null) {
      return 0;
    }
    final hours = selectedEndTime.value!
        .difference(selectedStartTime.value!)
        .inHours;
    return hours * pricePerHour;
  }

  /// Clear booking form
  void clearForm() {
    selectedDate.value = null;
    selectedStartTime.value = null;
    selectedEndTime.value = null;
    vehicleNumber.value = '';
  }
}
