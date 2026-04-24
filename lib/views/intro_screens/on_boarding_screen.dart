import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:sizer/sizer.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../auth/sign_in_screen.dart';
import '../auth/sign_up_screen.dart';
import '../constants/appButtons/app_button.dart';
import '../constants/app_icons.dart';
import '../constants/text_styles/medium_text.dart';

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  final pages = [
    {
      'image': AppIcons.onBoardingOne,
      'title': 'Discover Secure and Convenient Parking Spots Effortlessly',
      'button': 'Next',
    },
    {
      'image': AppIcons.onBoardingTwo,
      'title': 'Offer Your Parking Areas for Easy Revenue Generation',
      'button': "Let's Get Started",
    },
  ];

  void handleButtonPress() {
    if (currentIndex < pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Get.to(SignUpScreen.new);
    }
  }

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 500),
            child: Image.asset(
              pages[currentIndex]['image']!,
              key: ValueKey(currentIndex),
              width: 100.w,
              height: 100.h,
              fit: BoxFit.cover,
            ),
          ),

          PageView.builder(
            controller: _pageController,
            itemCount: pages.length,
            scrollDirection: Axis.horizontal,
            onPageChanged: (i) {
              setState(() => currentIndex = i);
            },
            itemBuilder: (context, index) {
              return const SizedBox.expand();
            },
          ),

          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Color.fromARGB(100, 0, 0, 0),
                      Color.fromARGB(240, 0, 0, 0),
                      Colors.black,
                    ],
                    stops: [0.0, 0.4, 0.7, 1.0],
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 88,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      transitionBuilder: (child, animation) {
                        return FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween(
                              begin: const Offset(0, 0.3),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        );
                      },
                      child: MediumText(
                        text: pages[currentIndex]['title']!,
                        key: ValueKey(currentIndex),
                        textAlign: TextAlign.center,
                        color: Colors.white,
                        fontSize: 25,
                        height: 1.2,
                      ),
                    ),
                  ),
                  const Gap(15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(pages.length, (i) {
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        height: currentIndex == i ? 6 : 8,
                        width: currentIndex == i ? 22 : 8,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white),
                          color: currentIndex == i
                              ? Colors.white
                              : Colors.white54,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 25),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(scale: animation, child: child),
                      );
                    },
                    child: SizedBox(
                      key: ValueKey(currentIndex),
                      height: 55,
                      width: double.infinity,
                      child: CustomButton(
                        text: pages[currentIndex]['button']!,
                        onTap: handleButtonPress,
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  GestureDetector(
                    onTap: () {},
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MediumText(
                          text: 'Already have an account?',
                          textAlign: TextAlign.center,
                          fontSize: 14,
                          color: Colors.white.withAlpha(200),
                        ),
                        ZoomTapAnimation(
                          onTap: () {
                            Get.to(SignInScreen.new);
                          },
                          child: const MediumText(
                            text: ' Sign In',
                            fontSize: 14,
                            textAlign: TextAlign.center,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
