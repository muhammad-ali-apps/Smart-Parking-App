import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';

import '../../app_widgets/custom_buttons/custom_multipurpose_container.dart';
import '../constants/appButtons/app_button.dart';
import '../constants/app_colors.dart';
import '../constants/app_icons.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/bold_text.dart';
import '../constants/text_styles/medium_text.dart';
import '../constants/text_styles/semi_bold_text.dart';
import 'book_parking.dart';
import 'parking_location.dart';

class ParkingDetailScreen extends StatefulWidget {
  const ParkingDetailScreen({super.key});

  @override
  State<ParkingDetailScreen> createState() => _ParkingDetailScreenState();
}

class _ParkingDetailScreenState extends State<ParkingDetailScreen>
    with SingleTickerProviderStateMixin {
  int selectedImageIndex = 0;
  late AnimationController _animationController;

  final List<String> images = [
    'https://images.unsplash.com/photo-1590674899484-d5640e854abe?w=800',
    'https://images.unsplash.com/photo-1506521781263-d8422e82f27a?w=800',
    'https://images.unsplash.com/photo-1573348722427-f1d6819fdf98?w=800',
    'https://images.unsplash.com/photo-1573348722427-f1d6819fdf98?w=800',
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 400),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DelayedDisplay(
        fadeIn: true,
        slidingBeginOffset: const Offset(0, 0),
        child: Column(
          children: [
            parkingImages(context),
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    children: [
                      spacing(),
                      parkingInfo(),
                      spacing(),
                      locationSection(),
                      spacing(),
                      descriptionSection(),
                      spacing(),
                      featuresSection(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: bookingButton(),
    );
  }

  Widget spacing() {
    return const Gap(14);
  }

  Widget parkingImages(BuildContext context) {
    return SizedBox(
      height: 280,
      child: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (child, animation) {
              return FadeTransition(opacity: animation, child: child);
            },
            child: Container(
              key: ValueKey<int>(selectedImageIndex),
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(images[selectedImageIndex]),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Positioned(
            top: 50,
            left: 16,
            child: GestureDetector(
              onTap: Get.back,
              child: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.arrow_back, color: Colors.black, size: 26),
              ),
            ),
          ),
          Positioned(
            bottom: 16,
            left: 16,
            right: 16,
            child: SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: images.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  return imageForList(images[index], index);
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget imageForList(String imageUrl, int index) {
    final isSelected = selectedImageIndex == index;

    return GestureDetector(
      onTap: () {
        if (selectedImageIndex != index) {
          setState(() {
            selectedImageIndex = index;
          });
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: 45,
        height: 25,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppColors.primaryColor : Colors.white,
            width: isSelected ? 2 : 2,
          ),
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget parkingInfo() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const BoldText(
                    text: 'Downtown Garage',
                    fontSize: 24,
                    height: 1.2,
                    maxLines: 4,
                  ),
                  const SizedBox(height: 4),
                  const AppSubtitleText(text: 'Commercial Parking'),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Image.asset(AppIcons.locationIcon, scale: 4.5),
                      const SizedBox(width: 4),
                      const MediumText(text: '0.3', color: Colors.black),
                      const AppSubtitleText(text: ' Km away'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        containerDesign(
          child: const Align(
            alignment: Alignment.topLeft,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SemiBoldText(text: '\$8', fontSize: 28, height: 1),
                    Gap(4),
                    AppSubtitleText(text: 'per hour', fontSize: 14),
                  ],
                ),
                CustomMultipurposeContainer(
                  bgColor: Color(0xffE9F5FF),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.0,
                      vertical: 8,
                    ),
                    child: MediumText(
                      text: 'Available',
                      color: Colors.black,
                      fontSize: 13,
                    ),
                  ),
                ),
                /*
                If Unavailable🔽
*/
                // CustomMultipurposeContainer(
                //   bgColor: Color(0xffFFE9E9),
                //   child: Padding(
                //     padding: const EdgeInsets.all(12.0),
                //     child: MediumText(
                //       text: "Unavailable",
                //       color: Color(0xffFF383C),
                //       fontSize: 13,
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget containerDesign({required Widget child}) {
    return CustomMultipurposeContainer(
      bgColor: Colors.white,
      needBorder: true,
      borderRad: 20,

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 15),
        child: child,
      ),
    );
  }

  Widget locationSection() {
    return GestureDetector(
      onTap: () {
        Get.to(ParkingLocation.new);
      },
      child: containerDesign(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SemiBoldText(text: 'Location', fontSize: 15),
                const SizedBox(height: 4),
                SizedBox(
                  width: 60.w,
                  child: const AppSubtitleText(
                    text: '121 Main Street, Downtown',
                    fontSize: 14,
                  ),
                ),
              ],
            ),
            Image.asset(AppIcons.navigationIcon, scale: 4),
          ],
        ),
      ),
    );
  }

  Widget descriptionSection() {
    return containerDesign(
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SemiBoldText(text: 'Description'),
          SizedBox(height: 4),
          AppSubtitleText(
            text:
                'Secure indoor parking facility in the heart of downtown. Ideal spot perfect for daily commuters and visitors.',
            fontSize: 14,
            maxLines: 3,
          ),
        ],
      ),
    );
  }

  Widget featuresSection() {
    return containerDesign(
      child: Align(
        alignment: Alignment.topLeft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SemiBoldText(text: 'Features'),
            const SizedBox(height: 6),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                featureChip('Indoor Parking'),
                featureChip('24/7 Access'),
                featureChip('EV Charger'),
                featureChip('CCTV Security'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget featureChip(String label) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(AppIcons.featuresIcon, scale: 4.1),
        const SizedBox(width: 6),
        AppSubtitleText(text: label, fontSize: 14, color: Colors.black),
      ],
    );
  }

  Widget bookingButton() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: CustomButton(
        text: 'Book Your Spot Now',
        onTap: () {
          Get.to(BookParking.new);
        },
      ),
    );
  }
}
