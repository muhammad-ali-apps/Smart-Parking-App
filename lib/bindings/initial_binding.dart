import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/booking_controller.dart';
import '../controllers/general_controller.dart';
import '../controllers/home_controller.dart';
import '../controllers/location_controller.dart';
import '../controllers/settings_controller.dart';
import '../services/api_service.dart';

/// Initial binding that registers all global controllers and services
/// This runs when the app starts
class InitialBinding extends Bindings {
  @override
  void dependencies() {
    // Services (permanent - stays throughout app lifecycle)
    Get.put(ApiService(), permanent: true);

    // Global Controllers
    Get.put(GeneralController(), permanent: true);

    // Feature Controllers (lazy - created when first accessed)
    Get.lazyPut(AuthController.new, fenix: true);
    Get.lazyPut(HomeController.new, fenix: true);
    Get.lazyPut(BookingController.new);
    Get.lazyPut(LocationController.new, fenix: true);
    Get.lazyPut(SettingsController.new, fenix: true);
  }
}
