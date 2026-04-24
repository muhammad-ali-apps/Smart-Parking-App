// Basic Flutter widget test for ParkThat app.
// This test verifies that the app configuration works correctly.

import 'package:flutter_test/flutter_test.dart';
import 'package:park_that/config/env_config.dart';

void main() {
  group('EnvConfig Tests', () {
    test('Staging environment is configured correctly', () {
      EnvConfig.init(Environment.staging);

      expect(EnvConfig.isStaging, true);
      expect(EnvConfig.isProduction, false);
      // expect(EnvConfig.apiBaseUrl, contains('staging'));
      expect(EnvConfig.appNameSuffix, ' (Staging)');
    });

    test('Production environment is configured correctly', () {
      EnvConfig.init(Environment.prod);

      expect(EnvConfig.isProduction, true);
      expect(EnvConfig.isStaging, false);
      expect(EnvConfig.apiBaseUrl, isNot(contains('staging')));
      expect(EnvConfig.appNameSuffix, isEmpty);
    });
  });
}
