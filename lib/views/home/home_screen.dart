import 'package:cached_network_image/cached_network_image.dart';
import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:sizer/sizer.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../app_widgets/alert_box/custom_alert_dialog.dart';
import '../../app_widgets/app_sides_switcher.dart';
import '../../app_widgets/avatar_placeholder.dart';
import '../../app_widgets/bottomsheets/home_filters_bottomsheet.dart';
import '../../app_widgets/custom_tiles/custom_nearby_parking_spaces_tile.dart';
import '../../app_widgets/maps.dart';
import '../../app_widgets/text_fields/custom_text_field.dart';
import '../../controllers/auth_controller.dart';
import '../../controllers/home_controller.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/app_lottie_animations.dart';
import '../constants/global_vars.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/medium_text.dart';
import '../constants/text_styles/semi_bold_text.dart';
import 'fast_parking/fast_parking.dart';
import 'notification_screen/notification_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  int currentSide = 0;
  bool isListView = false;
  late AnimationController _animationController;
  final TextEditingController searchController = TextEditingController();

  // Controllers
  final HomeController homeController = Get.find<HomeController>();
  final AuthController authController = Get.find<AuthController>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );

    // Listen to search input and call controller
    searchController.addListener(() {
      final query = searchController.text.trim();
      homeController.searchParking(query);
    });

    _animationController.forward();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAndShowLocationDialog();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    if (state == AppLifecycleState.resumed) {
      // Re-check permission when user returns from settings or background
      homeController.recheckLocationPermission();
    }
  }

  Future<void> _checkAndShowLocationDialog() async {
    final shouldShow = await homeController.shouldShowLocationDialog();
    if (!shouldShow || !mounted) return;
    _showLocationAccessDialog();
  }

  void _showLocationAccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return CustomAlertDialog(
          img: AppIcons.locationAccess,
          heading: 'Location Access',
          subHeading:
              'Allow your location access so you can find best parking space nearby you.',
          horizontalButtons: true,
          firstButtonWidth: 32.w,
          secondButtonWidth: 32.w,
          firstHorizButtonText: 'Deny',
          firstHorizButtonColor: AppColors.greyColor,
          firstHorizButtonTextColor: AppColors.blackColor,
          secondHorizButtonText: 'Allow',
          secondHorizButtonColor: AppColors.primaryColor,
          secondHorizButtonTextColor: AppColors.whiteColor,
          onTapped: () {
            homeController.onLocationDenied();
            Navigator.pop(context);
          },
          secondHorizButtonOnTap: () async {
            Navigator.pop(context);
            await homeController.requestLocationPermission();
          },
        );
      },
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _animationController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Gap(15),
                homeAppBar(),
                const Gap(15),
                Expanded(
                  child: Obx(() {
                    // Check if location permission is granted
                    if (!homeController.locationPermissionGranted.value) {
                      return _locationDeniedWidget();
                    }

                    final hasSearch =
                        homeController.searchQuery.value.isNotEmpty;
                    if (hasSearch || isListView) {
                      return listViewOfNearByParkingSpaces();
                    }
                    return const DelayedDisplay(
                      fadeIn: true,
                      slidingBeginOffset: Offset(0, 0),
                      child: MapSample(),
                    );
                  }),
                ),
              ],
            ),
          ),
          // Only show Map/List toggle when location permission is granted
          Obx(
            () => homeController.locationPermissionGranted.value
                ? Positioned(
                    bottom: 25,
                    right: 16,
                    child: GestureDetector(
                      onTap: () {
                        HapticFeedback.heavyImpact();
                        setState(() {
                          isListView = !isListView;
                        });
                        _animationController.reset();
                        _animationController.forward();
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        decoration: BoxDecoration(
                          color: AppColors.secondaryColor,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 13.0,
                            vertical: 8,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 200),
                                transitionBuilder:
                                    (
                                      Widget child,
                                      Animation<double> animation,
                                    ) {
                                      return FadeTransition(
                                        opacity: animation,
                                        child: SizeTransition(
                                          sizeFactor: animation,
                                          axis: Axis.horizontal,
                                          child: child,
                                        ),
                                      );
                                    },
                                child: MediumText(
                                  key: ValueKey<bool>(isListView),
                                  text: isListView ? 'Map' : 'List',
                                  fontSize: 15,
                                  color: Colors.white,
                                ),
                              ),
                              const Gap(9),
                              AnimatedSwitcher(
                                duration: const Duration(milliseconds: 400),
                                transitionBuilder:
                                    (
                                      Widget child,
                                      Animation<double> animation,
                                    ) {
                                      return RotationTransition(
                                        turns: animation,
                                        child: FadeTransition(
                                          opacity: animation,
                                          child: child,
                                        ),
                                      );
                                    },
                                child: Image.asset(
                                  isListView
                                      ? AppIcons.mapsIcon
                                      : AppIcons.listView,
                                  key: ValueKey<bool>(isListView),
                                  scale: 4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget homeAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          Row(
            children: [
              // User profile image
              Obx(() {
                final user = authController.currentUser.value;
                final profileImage = user?.profileImage;
                return ClipRRect(
                  borderRadius: BorderRadius.circular(100),
                  child: profileImage != null && profileImage.isNotEmpty
                      ? CachedNetworkImage(
                          imageUrl: profileImage,
                          width: 49,
                          height: 49,
                          fit: BoxFit.cover,
                          placeholder: (context, url) =>
                              const AvatarPlaceholder(),
                          errorWidget: (context, url, error) =>
                              const AvatarPlaceholder(),
                        )
                      : const AvatarPlaceholder(),
                );
              }),
              const Gap(10),
              // User name
              Expanded(
                child: Obx(() {
                  final user = authController.currentUser.value;
                  final name = user?.name ?? 'User';
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AppSubtitleText(
                        text: 'Welcome back,',
                        fontSize: 11,
                      ),
                      SemiBoldText(
                        text: name,
                        fontSize: 18,
                        color: Colors.black,
                      ),
                    ],
                  );
                }),
              ),

              const SidesSwitcher(),
              GestureDetector(
                onTap: () {
                  HapticFeedback.heavyImpact();
                  Get.to(FastParking.new);
                  setState(() {
                    GlobalVariables.isFastParking = true;
                  });
                },
                child: Lottie.asset(
                  AppLottieAnimations.scanner,
                  height: 46,
                  width: 46,
                  repeat: false,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.to(NotificationScreen.new);
                },
                child: Image.asset(AppIcons.notificationIcon, scale: 4.3),
              ),
            ],
          ),
          const Gap(14),
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  controller: searchController,
                  onChanged: homeController.searchParking,
                  verticalContentPadding: 12,
                  prefixIcon: AppIcons.searchIcon,
                  hintText: 'Search location',
                  hintStyle: const TextStyle(
                    fontSize: 14,
                    fontFamily: 'medium',
                    color: Colors.black54,
                  ),
                ),
              ),
              const Gap(10),
              ZoomTapAnimation(
                onTap: () => showFilterBottomSheet(context),
                child: Container(
                  height: 43,
                  width: 43,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    border: Border.all(
                      color: Colors.black.withValues(alpha: 0.1),
                    ),
                  ),
                  child: Image.asset(
                    'assets/app_icons/filter-vertical.png',
                    scale: 4,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Fallback UI shown when location permission is denied
  Widget _locationDeniedWidget() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppIcons.locationAccess, scale: 3),
            const Gap(24),
            const SemiBoldText(
              text: 'Location Access Required',
              fontSize: 20,
              color: AppColors.blackColor,
            ),
            const Gap(12),
            const AppSubtitleText(
              text:
                  'Allow location access to find the best parking spaces near you. You can enable it from your device settings.',
              fontSize: 13,
              textAlign: TextAlign.center,
            ),
            const Gap(28),
            GestureDetector(
              onTap: () async {
                // First re-check in case permission was already granted
                await homeController.recheckLocationPermission();
                if (!homeController.locationPermissionGranted.value) {
                  await homeController.openLocationSettings();
                }
              },
              child: Container(
                height: 52,
                width: 70.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100),
                  color: AppColors.primaryColor,
                ),
                child: const Center(
                  child: Text(
                    'Enable Location',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontFamily: 'semi-bold',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget listViewOfNearByParkingSpaces() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SemiBoldText(text: 'Nearby Parking Spaces', fontSize: 16),
          const Gap(10),
          Expanded(
            child: Obx(() {
              // Loading state
              if (homeController.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              // Error state
              if (homeController.hasError.value) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const AppSubtitleText(
                        text: 'Something went wrong',
                        fontSize: 14,
                      ),
                      const Gap(12),
                      TextButton(
                        onPressed: homeController.refreshData,
                        child: MediumText(
                          text: 'Retry',
                          fontSize: 14,
                          color: AppColors.primaryColor,
                        ),
                      ),
                    ],
                  ),
                );
              }

              final parkings = homeController.filteredParkings;

              // Empty state
              if (parkings.isEmpty) {
                return const Center(
                  child: AppSubtitleText(
                    text: 'No parking spaces found',
                    fontSize: 14,
                  ),
                );
              }

              // List with pull-to-refresh
              return RefreshIndicator(
                onRefresh: homeController.refreshData,
                child: DelayedDisplay(
                  fadeIn: true,
                  slidingBeginOffset: const Offset(0, 0),
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics(),
                    ),
                    itemCount: parkings.length,
                    itemBuilder: (context, index) {
                      final parking = parkings[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: CustomNearbyParkingSpacesTile(
                          title: parking.name ?? 'Unknown',
                          type: parking.isOpen == true ? 'Open' : 'Closed',
                          distance: '0.3', // TODO: calculate from lat/lng
                          price:
                              parking.pricePerHour?.toStringAsFixed(0) ?? '0',
                          isAvailable: !parking.isFull,
                          hasIndoor: false, // TODO: map from API
                          has24_7: false, // TODO: map from API
                          hasEVCharger: false, // TODO: map from API
                        ),
                      );
                    },
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
