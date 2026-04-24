import 'package:get/get.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../config/env_config.dart';

/// App Info Service to get app version and other info
class AppInfoService extends GetxService {
  late PackageInfo _packageInfo;

  // Observable version info
  final appVersion = ''.obs;
  final buildNumber = ''.obs;
  final fullVersion = ''.obs;

  /// Initialize the service
  Future<AppInfoService> init() async {
    _packageInfo = await PackageInfo.fromPlatform();
    _updateVersionInfo();
    return this;
  }

  void _updateVersionInfo() {
    appVersion.value = _packageInfo.version;
    buildNumber.value = _packageInfo.buildNumber;

    // Add suffix based on environment
    final String suffix = EnvConfig.isStaging ? '-stag' : '';
    fullVersion.value =
        '${_packageInfo.version}+${_packageInfo.buildNumber}$suffix';
  }

  /// Get version string (e.g., "1.0.0")
  String get version => _packageInfo.version;

  /// Get build number (e.g., "1")
  String get build => _packageInfo.buildNumber;

  /// Get full version with environment suffix
  /// Production: "1.0.0+1"
  /// Staging: "1.0.0+1-stag"
  String get versionWithSuffix {
    final String suffix = EnvConfig.isStaging ? '-stag' : '';
    return '${_packageInfo.version}+${_packageInfo.buildNumber}$suffix';
  }

  /// Get display version for UI
  /// Production: "v1.0.0 (1)"
  /// Staging: "v1.0.0 (1) - Staging"
  String get displayVersion {
    final String env = EnvConfig.isStaging ? ' - Staging' : '';
    return 'v${_packageInfo.version} (${_packageInfo.buildNumber})$env';
  }

  /// Get app name
  String get appName => _packageInfo.appName;

  /// Get package name
  String get packageName => _packageInfo.packageName;
}
