import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../app_widgets/custom_tiles/locations_tile.dart';
import '../../app_widgets/shimmer_loading/shimmer_loading.dart';
import '../../controllers/location_controller.dart';
import '../constants/app_colors.dart';
import '../constants/text_styles/bold_text.dart';
import 'add_location.dart';

class LocationsScreen extends StatefulWidget {
  const LocationsScreen({super.key});

  @override
  State<LocationsScreen> createState() => _LocationsScreenState();
}

class _LocationsScreenState extends State<LocationsScreen> {
  final LocationController controller = Get.find<LocationController>();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Listen for scroll to bottom → load more
    _scrollController.addListener(_onScroll);
    // Background refresh: show cached data immediately, then silently
    // call API and update the list when response arrives
    controller.fetchParkingLocations(refresh: true);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (!controller.isLoadingMore.value && controller.hasMorePages) {
        controller.onLoadMore();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Gap(10),
              const BoldText(text: 'Locations', fontSize: 20),
              const Gap(10),
              Expanded(
                child: Obx(() {
                  // Shimmer on first load
                  if (controller.isFirstLoad.value &&
                      controller.parkingLocations.isEmpty) {
                    return const ShimmerListView(itemCount: 4);
                  }

                  // Empty state
                  if (controller.parkingLocations.isEmpty) {
                    return RefreshIndicator(
                      color: AppColors.primaryColor,
                      onRefresh: controller.onRefresh,
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: SizedBox(
                          height: MediaQuery.of(context).size.height * 0.6,
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.location_off_outlined,
                                  size: 64,
                                  color: Colors.grey.shade400,
                                ),
                                const Gap(12),
                                Text(
                                  'No parking locations yet',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontFamily: 'medium',
                                    color: Colors.grey.shade500,
                                  ),
                                ),
                                const Gap(6),
                                Text(
                                  'Tap + to add your first location',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontFamily: 'medium',
                                    color: Colors.grey.shade400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  }

                  // Data loaded — RefreshIndicator + ListView
                  return RefreshIndicator(
                    color: AppColors.primaryColor,
                    onRefresh: controller.onRefresh,
                    child: ListView.builder(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(
                        parent: BouncingScrollPhysics(),
                      ),
                      itemCount:
                          controller.parkingLocations.length +
                          (controller.isLoadingMore.value ? 1 : 0),
                      padding: const EdgeInsets.only(bottom: 70),
                      itemBuilder: (context, index) {
                        // Loading indicator at the bottom
                        if (index == controller.parkingLocations.length) {
                          return Padding(
                            padding: const EdgeInsets.all(16),
                            child: Center(
                              child: SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.primaryColor,
                                ),
                              ),
                            ),
                          );
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8.0),
                          child: LocationsTile(
                            location: controller.parkingLocations[index],
                          ),
                        );
                      },
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        floatingActionButton: GestureDetector(
          onTap: () {
            Get.to(() => const AddLocationScreen(forAddLocation: true));
          },
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Container(
              height: 56,
              width: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primaryColor,
              ),
              child: Image.asset('assets/app_icons/add.png', scale: 3.5),
            ),
          ),
        ),
      ),
    );
  }
}
