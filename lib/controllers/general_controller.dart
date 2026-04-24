import 'package:get/get.dart';
import 'base_controller.dart';

/// General controller for app-wide state management
/// Handles global state like user session, theme, connectivity etc.
class GeneralController extends BaseController {
  // User session state
  final isLoggedIn = false.obs;
  final userRole = ''.obs; // 'driver' or 'user'

  // App state
  final isFirstLaunch = true.obs;
  final selectedNavIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeApp();
  }

  /// Initialize app state
  Future<void> _initializeApp() async {
    // TODO: Check if user is logged in from local storage
    // TODO: Load user preferences
  }

  /// Set user login state
  void setLoggedIn(bool value, {String role = ''}) {
    isLoggedIn.value = value;
    if (role.isNotEmpty) {
      userRole.value = role;
    }
  }

  /// Update bottom navigation index
  void updateNavIndex(int index) {
    selectedNavIndex.value = index;
  }

  /// Logout user
  void logout() {
    isLoggedIn.value = false;
    userRole.value = '';
    // TODO: Clear local storage
    // TODO: Navigate to login screen
  }
}
