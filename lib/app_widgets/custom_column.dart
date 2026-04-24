import 'package:flutter/cupertino.dart';

class CustomColumn extends StatelessWidget {
  const CustomColumn({
    super.key,
    required this.children,
    this.mainAxisAlignment,
    this.crossAxisAlignment,
    this.mainAxisSize,
    this.textBaseline,
    this.scrollable = true,
  });
  final List<Widget> children;
  final MainAxisAlignment? mainAxisAlignment;
  final CrossAxisAlignment? crossAxisAlignment;
  final MainAxisSize? mainAxisSize;
  final TextBaseline? textBaseline;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final Widget column = Padding(
      padding: const EdgeInsets.only(bottom: 30.0),
      child: Column(
        mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.start,
        crossAxisAlignment: crossAxisAlignment ?? CrossAxisAlignment.start,
        mainAxisSize: mainAxisSize ?? MainAxisSize.max,
        textBaseline: textBaseline,
        children: children,
      ),
    );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: scrollable
          ? SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: column,
            )
          : column,
    );
  }
}
