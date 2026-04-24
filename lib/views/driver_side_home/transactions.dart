import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../app_widgets/custom_appbar/appbar.dart';
import '../../app_widgets/custom_buttons/custom_multipurpose_container.dart';
import '../../app_widgets/custom_column.dart';
import '../constants/text_styles/app_subtitle_text.dart';
import '../constants/text_styles/semi_bold_text.dart';

class Transactions extends StatefulWidget {
  const Transactions({super.key});

  @override
  State<Transactions> createState() => _TransactionsState();
}

class _TransactionsState extends State<Transactions> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarr(title: 'Transactions'),
      body: CustomColumn(children: [const Gap(10), transactionHistory()]),
    );
  }

  Widget transactionHistory() {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      shrinkWrap: true,
      itemCount: 20,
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
}
