import 'package:flutter/material.dart';

class BoldText extends StatefulWidget {
  const BoldText({
    super.key,
    required this.text,
    this.textAlign,
    this.maxLines,
    this.color,
    this.fontSize,
    this.height,
    this.textDecoration,
  });

  final String text;
  final int? maxLines;
  final TextAlign? textAlign;
  final Color? color;
  final TextDecoration? textDecoration;
  final double? fontSize;
  final double? height;

  @override
  State<BoldText> createState() => _BoldTextState();
}

class _BoldTextState extends State<BoldText> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text,
      style: TextStyle(
        decoration: widget.textDecoration,
        height: widget.height,
        overflow: TextOverflow.ellipsis,
        fontSize: widget.fontSize ?? 15,
        color: widget.color ?? Colors.black,
        fontFamily: 'bold',
      ),
      textAlign: widget.textAlign,
      maxLines: widget.maxLines,
    );
  }
}
