import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

/// Local storage service using GetStorage
/// Handles all local data persistence
class StorageService extends GetxService {
  late GetStorage _box;

  // Storage keys
  static const String keyToken = 'auth_token';
  static const String keyUser = 'user_data';
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyUserRole = 'user_role';
  static const String keyIsFirstLaunch = 'is_first_launch';
  static const String keyUserSide = 'user_side'; // true = Driver, false = Owner

  /// Initialize storage
  Future<StorageService> init() async {
    await GetStorage.init();
    _box = GetStorage();
    return this;
  }

  /// Write data
  Future<void> write(String key, dynamic value) async {
    await _box.write(key, value);
  }

  /// Read data
  T? read<T>(String key) {
    return _box.read<T>(key);
  }

  /// Remove data
  Future<void> remove(String key) async {
    await _box.remove(key);
  }

  /// Clear all data
  Future<void> clearAll() async {
    await _box.erase();
  }

  // Convenient methods for common operations

  /// Save auth token
  Future<void> saveToken(String token) async {
    await write(keyToken, token);
  }

  /// Get auth token
  String? getToken() {
    return read<String>(keyToken);
  }

  /// Check if token exists
  bool hasToken() {
    return getToken() != null && getToken()!.isNotEmpty;
  }

  /// Save login state
  Future<void> setLoggedIn(bool value) async {
    await write(keyIsLoggedIn, value);
  }

  /// Check if logged in
  bool isLoggedIn() {
    return read<bool>(keyIsLoggedIn) ?? false;
  }

  /// Save user role
  Future<void> setUserRole(String role) async {
    await write(keyUserRole, role);
  }

  /// Get user role
  String? getUserRole() {
    return read<String>(keyUserRole);
  }

  /// Set first launch completed
  Future<void> setFirstLaunchCompleted() async {
    await write(keyIsFirstLaunch, false);
  }

  /// Check if first launch
  bool isFirstLaunch() {
    return read<bool>(keyIsFirstLaunch) ?? true;
  }

  /// Save user side (true = Driver, false = Owner)
  Future<void> setUserSide(bool isDriverSide) async {
    await write(keyUserSide, isDriverSide);
  }

  /// Get user side (defaults to Driver/true)
  bool getUserSide() {
    return read<bool>(keyUserSide) ?? true;
  }

  /// Logout - clear auth related data
  Future<void> logout() async {
    await remove(keyToken);
    await remove(keyUser);
    await setLoggedIn(false);
    await remove(keyUserRole);
  }
}
