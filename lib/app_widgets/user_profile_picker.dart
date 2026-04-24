import 'dart:developer';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

import '../views/constants/app_colors.dart';
import '../views/constants/app_icons.dart';
import '../views/constants/text_styles/semi_bold_text.dart';

class ProfilePicker extends StatefulWidget {
  const ProfilePicker({
    super.key,
    this.forMyProfile,
    this.forSettingScreen = false,
    this.height,
    this.width,
  });

  @override
  State<ProfilePicker> createState() => _ProfilePickerState();
  final double? height;
  final double? width;
  final bool? forMyProfile;
  final bool? forSettingScreen;
}

class _ProfilePickerState extends State<ProfilePicker>
    with SingleTickerProviderStateMixin {
  ImagePicker picker = ImagePicker();
  XFile? image;
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _showImageSourceDialog() async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
          child: SafeArea(
            child: Wrap(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 10, bottom: 20),
                  child: Column(
                    children: [
                      Container(
                        width: 44,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[400],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const SemiBoldText(
                        text: 'Select Image Source',
                        fontSize: 18,
                      ),
                      const SizedBox(height: 15),
                      ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.secondaryColor.withValues(
                              alpha: 0.1,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            CupertinoIcons.camera_fill,
                            color: AppColors.secondaryColor,
                          ),
                        ),
                        title: const Text(
                          'Camera',
                          style: TextStyle(fontFamily: 'medium'),
                        ),
                        onTap: () async {
                          Navigator.pop(context);
                          await _pickImage(ImageSource.camera);
                        },
                      ),
                      ListTile(
                        leading: Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: AppColors.secondaryColor.withValues(
                              alpha: 0.1,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            CupertinoIcons.photo_fill,
                            color: AppColors.secondaryColor,
                          ),
                        ),
                        title: const Text(
                          'Gallery',
                          style: TextStyle(fontFamily: 'medium'),
                        ),
                        onTap: () async {
                          Navigator.pop(context);
                          await _pickImage(ImageSource.gallery);
                        },
                      ),
                      if (image != null)
                        ListTile(
                          leading: Container(
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: Colors.red.withValues(alpha: 0.1),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              CupertinoIcons.trash_fill,
                              color: Colors.red,
                            ),
                          ),
                          title: const Text(
                            'Remove Photo',
                            style: TextStyle(fontFamily: 'medium'),
                          ),
                          onTap: () {
                            Navigator.pop(context);
                            setState(() {
                              image = null;
                            });
                          },
                        ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickImage(ImageSource source) async {
    try {
      final XFile? pickedImage = await picker.pickImage(
        source: source,
        maxWidth: 1800,
        maxHeight: 1800,
        imageQuality: 85,
      );

      if (pickedImage != null) {
        setState(() {
          image = pickedImage;
        });
        _animationController.reset();
        await _animationController.forward();
      }
    } catch (e) {
      log('$e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: Stack(
            children: [
              Container(
                height: widget.height ?? 130,
                width: widget.width ?? 130,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: image != null
                      ? Border.all(color: Colors.black12)
                      : null,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: image != null
                    ? AnimatedBuilder(
                        animation: _animationController,
                        builder: (context, child) {
                          return Transform.scale(
                            scale: _scaleAnimation.value,
                            child: Opacity(
                              opacity: _fadeAnimation.value,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(90),
                                child: Image(
                                  image: FileImage(File(image!.path)),
                                  fit: BoxFit.cover,
                                  height: Get.height,
                                  width: Get.width,
                                ),
                              ),
                            ),
                          );
                        },
                      )
                    : Image.asset(
                        AppIcons.userProfilePlaceHolderIcon,
                        scale: 4,
                      ),
              ),
              Positioned(
                bottom: 2,
                right: 3,
                child: GestureDetector(
                  onTap: _showImageSourceDialog,
                  child: Container(
                    height: 32,
                    width: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.secondaryColor,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      CupertinoIcons.camera_fill,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        SemiBoldText(
          text: widget.forSettingScreen == true
              ? 'Change image'
              : 'Upload Image',
          color: Colors.black,
        ),
      ],
    );
  }
}
