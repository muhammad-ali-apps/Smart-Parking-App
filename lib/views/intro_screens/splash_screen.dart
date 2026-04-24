import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app_widgets/custom_bottom_nav_bar.dart';
import '../../app_widgets/driver_side_bottombar/driver_side_bottombar.dart';
import '../../controllers/auth_controller.dart';
import '../../services/api_service.dart';
import '../../utils/storage_service.dart';
import '../constants/global_vars.dart';
import 'on_boarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> reveal;
  late Animation<double> fade;
  late Animation<double> zoom;

  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    reveal = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeInOutQuad));

    fade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeIn));

    zoom = Tween<double>(
      begin: 0.92,
      end: 1.05,
    ).animate(CurvedAnimation(parent: controller, curve: Curves.easeOutCubic));

    controller.forward();

    // Check session after splash animation
    _checkSessionAndNavigate();

    super.initState();
  }

  Future<void> _checkSessionAndNavigate() async {
    // Wait for splash animation
    await Future.delayed(const Duration(seconds: 3));

    final storage = Get.find<StorageService>();
    final api = Get.find<ApiService>();

    // Check if user is logged in from cache
    if (storage.isLoggedIn() && storage.hasToken()) {
      // Get token from cache and set it in API service
      final token = storage.getToken();
      if (token != null) {
        api.setAuthToken(token);

        // Fetch user details from API
        final authController = Get.find<AuthController>();
        final success = await authController.getUserDetail();

        if (success) {
          // Restore user side preference
          final isDriverSide = storage.getUserSide();
          GlobalVariables.userSide = isDriverSide;

          // Navigate to the correct side
          if (isDriverSide) {
            await Get.offAll(CustomBottomNavBar.new);
          } else {
            await Get.offAll(DriverSideBottombar.new);
          }
          return;
        }
      }
      // Token is invalid, clear cache
      await storage.logout();
    }

    // User not logged in or session expired, navigate to onboarding
    await Get.offAll(OnBoardingScreen.new);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: AnimatedBuilder(
          animation: controller,
          builder: (_, child) {
            return Opacity(
              opacity: fade.value,
              child: ClipPath(
                clipper: _CircleReveal(reveal.value),
                child: Transform.scale(scale: zoom.value, child: child),
              ),
            );
          },
          child: Image.asset('assets/app_logo/park_that_logo.png', scale: 4),
        ),
      ),
    );
  }
}

class _CircleReveal extends CustomClipper<Path> {
  _CircleReveal(this.progress);
  final double progress;

  @override
  Path getClip(Size size) {
    final radius = size.width * progress * 2;
    return Path()..addOval(
      Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2),
        radius: radius,
      ),
    );
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> old) => true;
}
