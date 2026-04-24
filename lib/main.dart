import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import 'bindings/initial_binding.dart';
import 'config/env_config.dart';
import 'services/app_info_service.dart';
import 'utils/storage_service.dart';
import 'views/constants/app_colors.dart';
import 'views/intro_screens/splash_screen.dart';

/// Default main entry point (uses staging by default for development)
void main() async {
  // Default to staging for direct flutter run
  EnvConfig.init(Environment.staging);
  mainCommon();
}

/// Common main function called by all flavor entry points
void mainCommon() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize services before running app
  await Get.putAsync(() => AppInfoService().init());
  await Get.putAsync(() => StorageService().init());

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Sizer(
      builder: (context, orientation, deviceType) {
        return GetMaterialApp(
          initialBinding: InitialBinding(),
          title: 'ParkThat${EnvConfig.appNameSuffix}',
          builder: (context, child) {
            return GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: const TextScaler.linear(1.0)),
                child: child!,
              ),
            );
          },
          theme: ThemeData(scaffoldBackgroundColor: AppColors.scaffoldColor),
          debugShowCheckedModeBanner: EnvConfig.isStaging,
          home: const SplashScreen(),
        );
      },
    );
  }
}
