import 'package:flutter/material.dart';

class SemiBoldText extends StatefulWidget {
  const SemiBoldText({
    super.key,
    required this.text,
    this.textAlign,
    this.maxLines,
    this.color,
    this.fontSize,
    this.height,
  });

  final String text;
  final int? maxLines;
  final TextAlign? textAlign;
  final Color? color;
  final double? fontSize;
  final double? height;

  @override
  State<SemiBoldText> createState() => _SemiBoldTextState();
}

class _SemiBoldTextState extends State<SemiBoldText> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text,
      style: TextStyle(
        overflow: TextOverflow.ellipsis,
        fontSize: widget.fontSize ?? 15,
        color: widget.color ?? Colors.black,
        fontFamily: 'semi-bold',
        height: widget.height,
      ),
      textAlign: widget.textAlign,
      maxLines: widget.maxLines,
      overflow: TextOverflow.ellipsis,
    );
  }
}
