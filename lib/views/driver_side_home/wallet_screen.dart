import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gap/gap.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

import '../../app_widgets/alert_box/custom_alert_dialog.dart';
import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/custom_button.dart';
import '../../app_widgets/custom_buttons/custom_multipurpose_container.dart';
import '../../app_widgets/custom_column.dart';
import '../constants/app_icons.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/semi_bold_text.dart';
import 'transactions.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarr(title: 'Wallet'),
      body: CustomColumn(
        children: [
          availableBalanceTile(),
          const Gap(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SemiBoldText(text: 'Transaction', fontSize: 20),
              ZoomTapAnimation(
                onTap: () {
                  Get.to(Transactions.new);
                },
                child: const AppSubtitleText(text: 'View all', fontSize: 12),
              ),
            ],
          ),
          const Gap(5),
          transactionHistory(),
        ],
      ),
    );
  }

  Widget transactionHistory() {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      shrinkWrap: true,
      itemCount: 7,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 13.0),
          child: CustomMultipurposeContainer(
            bgColor: Colors.white,
            borderRad: 15,
            needBorder: true,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Expanded(
                              child: SemiBoldText(
                                text: 'Jane Cooper',
                                fontSize: 17,
                              ),
                            ),
                            const Gap(10),
                            Container(
                              height: 25,
                              width: 92,
                              decoration: BoxDecoration(
                                color: Colors.orange,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              child: const Center(
                                child: SemiBoldText(
                                  text: 'Pending',
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const Gap(6),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            AppSubtitleText(
                              text: '12 Dec,2023  10:00AM',
                              fontSize: 12,
                            ),
                            SemiBoldText(text: 'USD\$ 100'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget availableBalanceTile() {
    return GestureDetector(
      onTap: () {},
      child: CustomMultipurposeContainer(
        bgColor: Colors.white,
        needBorder: true,
        borderRad: 20,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SemiBoldText(text: 'Available Balance'),
                  AppSubtitleText(text: '25 Nov, 2025', fontSize: 14),
                ],
              ),
              const Gap(10),
              const SemiBoldText(text: '\$2,500.00', fontSize: 37),
              const Gap(16),
              CustomButton(
                text: 'Withdraw',
                height: 50,
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => const WithdrawalDialog(),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class WithdrawalDialog extends StatefulWidget {
  const WithdrawalDialog({super.key});

  @override
  State<WithdrawalDialog> createState() => _WithdrawalDialogState();
}

class _WithdrawalDialogState extends State<WithdrawalDialog> {
  final TextEditingController _amountController = TextEditingController(
    text: '',
  );

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      child: Container(
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
          bottom: 20,
          top: 10,
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Close Button
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: Get.back,
                child: const Icon(Icons.close, size: 32),
              ),
            ),
            const SizedBox(height: 16),

            // Title
            const Text(
              'Enter Amount to Withdraw',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 23,
                color: Colors.black,
                fontFamily: 'semi-bold',
                height: 1.2,
              ),
            ),
            const SizedBox(height: 32),

            // Amount Input
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 0),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(50),
              ),
              child: TextField(
                controller: _amountController,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'semi-bold',
                ),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d{0,2}')),
                ],
                cursorColor: Colors.black,
                decoration: const InputDecoration(
                  border: InputBorder.none,
                  hintText: '00.00',
                  hintStyle: TextStyle(
                    color: Colors.black54,
                    fontFamily: 'medium',
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                  ),
                  prefixText: '\$',
                  prefixStyle: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'semi-bold',
                    color: Colors.grey,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Withdraw Button
            CustomButton(
              text: 'Withdraw',
              onTap: () {
                Get.back();
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return CustomAlertDialog(
                      img: DialogIcons.successIcon,
                      heading: 'Money on the way',
                      buttonName: 'Continue',
                      subHeading:
                          'Congratulations! You will receive payment shortly..',
                      onTapped: () {
                        Get.back();

                        // Get.to();
                      },
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
