import 'package:flutter/material.dart';

class CustomMultipurposeContainer extends StatefulWidget {
  const CustomMultipurposeContainer({
    super.key,
    required this.child,
    this.bgColor,
    this.borderRad,
    this.needBorder,
    this.borderColor,
    this.borderThickness,
  });

  final Widget child;
  final Color? bgColor;
  final double? borderRad;
  final bool? needBorder;
  final Color? borderColor;
  final double? borderThickness;

  @override
  State<CustomMultipurposeContainer> createState() =>
      _CustomMultipurposeContainerState();
}

class _CustomMultipurposeContainerState
    extends State<CustomMultipurposeContainer> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          color: widget.needBorder == true
              ? (widget.borderColor ?? Colors.black.withAlpha(20))
              : Colors.transparent,
          width: widget.borderThickness ?? 1.0,
        ),
        borderRadius: BorderRadius.circular(widget.borderRad ?? 40),
        color: widget.bgColor,
      ),
      child: Center(child: widget.child),
    );
  }
}
