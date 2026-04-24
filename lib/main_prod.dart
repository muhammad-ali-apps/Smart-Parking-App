import 'config/env_config.dart';
import 'main.dart';

/// Entry point for PRODUCTION environment
void main() {
  // Initialize production environment
  EnvConfig.init(Environment.prod);

  // Run the app
  mainCommon();
}
