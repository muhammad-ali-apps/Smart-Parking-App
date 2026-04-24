import 'config/env_config.dart';
import 'main.dart';

/// Entry point for STAGING environment
void main() {
  // Initialize staging environment
  EnvConfig.init(Environment.staging);

  // Run the app
  mainCommon();
}
