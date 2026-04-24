import 'package:delayed_display/delayed_display.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../app_widgets/custom_appbar/appbar.dart';
import '../constants/text_styles/medium_text.dart';
import '../constants/text_styles/semi_bold_text.dart';

class TermsAndConditionsScreen extends StatefulWidget {
  const TermsAndConditionsScreen({super.key});

  @override
  State<TermsAndConditionsScreen> createState() =>
      _TermsAndConditionsScreenState();
}

class _TermsAndConditionsScreenState extends State<TermsAndConditionsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBarr(title: 'Terms and conditions'),
      body: SafeArea(
        child: DelayedDisplay(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Gap(10),
                  const SemiBoldText(
                    text: 'Terms and conditions',
                    fontSize: 15,
                  ),
                  spacing(),
                  const MediumText(
                    text:
                        'Lorem ipsum dolor sit amet consectetur. Facilisis tempus nullam morbi at viverra dis. Vitae adipiscing nisl amet consequat urna duis nunc elementum tristique. Nec sed tortor auctor tristique cursus morbi sit id urna.',
                    maxLines: 5,
                  ),
                  spacing(height: 30),
                  const SemiBoldText(text: 'Heading', fontSize: 15),
                  spacing(),
                  const MediumText(
                    text:
                        'Lorem ipsum dolor sit amet consectetur. Facilisis tempus nullam morbi at viverra dis. Vitae adipiscing nisl amet consequat urna duis nunc elementum tristique. Nec sed tortor auctor tristique cursus morbi sit id urna.',
                    maxLines: 5,
                  ),
                  spacing(height: 30),
                  const SemiBoldText(text: 'Heading', fontSize: 15),
                  spacing(),
                  const MediumText(
                    text:
                        'Lorem ipsum dolor sit amet consectetur. Facilisis tempus nullam morbi at viverra dis. Vitae adipiscing nisl amet consequat urna duis nunc elementum tristique. Nec sed tortor auctor tristique cursus morbi sit id urna.',
                    maxLines: 5,
                  ),
                  spacing(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget spacing({double? height}) => SizedBox(height: height ?? 10);
}
