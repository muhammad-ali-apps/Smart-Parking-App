import 'package:flutter/material.dart';

class MediumText extends StatefulWidget {
  const MediumText({
    super.key,
    required this.text,
    this.textAlign,
    this.maxLines,
    this.fontSize,
    this.color,
    this.height,
    this.textOverflow,
  });

  final String text;
  final int? maxLines;
  final TextAlign? textAlign;
  final double? fontSize;
  final double? height;
  final TextOverflow? textOverflow;
  final Color? color;

  @override
  State<MediumText> createState() => _MediumTextState();
}

class _MediumTextState extends State<MediumText> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text,
      style: TextStyle(
        height: widget.height ?? 1.3,
        fontSize: widget.fontSize ?? 15,
        fontFamily: 'medium',
        color: widget.color ?? Colors.black.withValues(alpha: 0.5),
      ),
      textAlign: widget.textAlign,
      overflow: TextOverflow.ellipsis,
      maxLines: widget.maxLines ?? 3,
    );
  }
}
