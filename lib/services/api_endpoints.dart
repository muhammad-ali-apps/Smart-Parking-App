/// All API endpoints in one place
/// Easy to manage and update
/// Note: Base URL is defined in EnvConfig for environment-specific URLs
class ApiEndpoints {
  // Auth endpoints
  static const String login = '/login';
  static const String register = '/register';
  static const String verifyOtp = '/verify-otp';
  static const String sendOtp = '/auth/send-otp';
  static const String forgotPassword = '/forgot-password';
  static const String resendOtp = '/resend-otp';
  static const String resetPassword = '/reset-password';
  static const String logout = '/auth/logout';

  // User endpoints
  static const String userProfile = '/user/profile';
  static const String userDetail = '/user/detail';
  static const String updateProfile = '/user/update';
  static const String userLogout = '/user/logout';
  static const String deleteAccount = '/user/delete';
  static const String changePassword = '/user/change-password';
  static const String editProfile = '/user/edit-profile';
  static const String updateLocation = '/user/update-location';

  // Parking endpoints
  static const String parkingLocations = '/parking/locations';
  static const String parkingDetails = '/parking/details';
  static const String searchParking = '/parking/search';

  // Booking endpoints
  static const String createBooking = '/booking/create';
  static const String bookingHistory = '/booking/history';
  static const String cancelBooking = '/booking/cancel';
  static const String activeBookings = '/booking/active';

  // Driver endpoints
  static const String driverBookings = '/driver/bookings';
  static const String driverStats = '/driver/stats';

  // Static Data endpoints
  static const String parkingLocationFeatures = '/parking-location-features';
  static const String parkingLocationTypes = '/parking-location-types';

  // Location management endpoints
  static const String addParkingLocation = '/add-parking-location';
  static const String editParkingLocation = '/edit-parking-location';
  static const String getParkingLocations = '/get-parking-locations';
  static const String deleteParkingLocation = '/delete-parking-location';
  static const String updateParkingStatus = '/parking-location/update-status';
}
