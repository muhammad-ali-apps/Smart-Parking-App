/// Environment types for the app
enum Environment { staging, prod }

/// Environment configuration class
/// Handles different API URLs and settings based on environment
class EnvConfig {
  static late Environment environment;

  /// Initialize environment
  static void init(Environment env) {
    environment = env;
  }

  /// Get API base URL based on environment
  static String get apiBaseUrl {
    switch (environment) {
      case Environment.staging:
        return 'https://parkthat.beckcircle.com/api';
      case Environment.prod:
        return 'https://parkthat.beckcircle.com/api';
    }
  }

  /// Check if running in production
  static bool get isProduction => environment == Environment.prod;

  /// Check if running in staging
  static bool get isStaging => environment == Environment.staging;

  /// Get environment name
  static String get environmentName {
    switch (environment) {
      case Environment.staging:
        return 'Staging';
      case Environment.prod:
        return 'Production';
    }
  }

  /// Enable/disable debug features based on environment
  static bool get enableDebugFeatures => environment == Environment.staging;

  /// Get app name suffix for different environments
  static String get appNameSuffix {
    switch (environment) {
      case Environment.staging:
        return ' (Staging)';
      case Environment.prod:
        return '';
    }
  }
}
