import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';

import '../../controllers/home_controller.dart';
import '../../views/constants/appButtons/app_button.dart';
import '../../views/constants/app_colors.dart';
import '../../views/constants/text_styles/app_subtitle_text.dart';
import '../../views/constants/text_styles/semi_bold_text.dart';
import '../text_fields/custom_text_field.dart';

void showFilterBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (_) => const _FilterBottomSheet(),
  );
}

class _FilterBottomSheet extends StatefulWidget {
  const _FilterBottomSheet();

  @override
  State<_FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<_FilterBottomSheet> {
  final TextEditingController _textController = TextEditingController();
  final HomeController _homeController = Get.find<HomeController>();

  double maxPrice = 8;
  final Set<String> selected = {};

  final List<String> features = [
    'Indoor Parking',
    'CCTV Camera',
    'EV Charger',
    '24/7 Access',
  ];

  @override
  void initState() {
    super.initState();

    // Pre-populate from controller's current filter state
    final currentPrice = _homeController.maxPrice.value;
    if (currentPrice != null) {
      maxPrice = currentPrice;
      _textController.text = currentPrice.toStringAsFixed(2);
    } else {
      _textController.text = '8.00';
    }

    selected.addAll(_homeController.selectedFeatures);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      decoration: BoxDecoration(
        color: AppColors.scaffoldColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              height: 4,
              width: 44,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SemiBoldText(text: 'Filters', fontSize: 20),
          const SizedBox(height: 24),
          const SemiBoldText(text: 'Max Price per Hour:', fontSize: 15),
          const Gap(7),
          CustomTextField(
            prefixText: '\$ ',
            fillColor: Colors.white,
            hintText: '8.00',
            keyboardType: TextInputType.number,
            controller: _textController,
          ),
          const SizedBox(height: 15),
          const SemiBoldText(text: 'Features:', fontSize: 15),
          const SizedBox(height: 7),
          Wrap(
            spacing: 10,
            runSpacing: 12,
            children: features.map(chips).toList(),
          ),
          const SizedBox(height: 30),

          Row(
            children: [
              Expanded(
                child: CustomButton(
                  onTap: () {
                    _homeController.clearFilters();
                    Navigator.pop(context);
                  },
                  text: 'Clear',
                  buttonColor: Colors.white,
                  textColor: Colors.black,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CustomButton(
                  text: 'Apply',
                  textColor: Colors.white,
                  onTap: () {
                    // Parse price from text field
                    final price = double.tryParse(_textController.text.trim());

                    // Apply filters to controller
                    _homeController.applyFilters(
                      price: price,
                      features: Set<String>.from(selected),
                    );

                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  Widget chips(String title) {
    final isSelected = selected.contains(title);

    return GestureDetector(
      onTap: () {
        setState(() {
          isSelected ? selected.remove(title) : selected.add(title);
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? Colors.black : Colors.transparent,
            width: 1.5,
          ),
          boxShadow: [
            if (!isSelected)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 8,
              ),
          ],
        ),
        child: AppSubtitleText(text: title, fontSize: 14, color: Colors.black),
      ),
    );
  }
}
