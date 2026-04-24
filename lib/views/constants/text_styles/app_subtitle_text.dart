import 'package:flutter/material.dart';

class AppSubtitleText extends StatefulWidget {
  const AppSubtitleText({
    super.key,
    required this.text,
    this.textAlign,
    this.maxLines,
    this.color,
    this.fontSize,
    this.height,
    this.fontFam,
  });

  final String text;
  final String? fontFam;
  final int? maxLines;
  final TextAlign? textAlign;
  final Color? color;
  final double? fontSize;
  final double? height;

  @override
  State<AppSubtitleText> createState() => _AppSubtitleTextState();
}

class _AppSubtitleTextState extends State<AppSubtitleText> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text,
      style: TextStyle(
        overflow: TextOverflow.ellipsis,
        fontSize: widget.fontSize ?? 15,
        color: widget.color ?? Colors.black.withValues(alpha: 0.5),
        fontFamily: widget.fontFam ?? 'regular',
        height: widget.height ?? 1.2,
      ),
      textAlign: widget.textAlign,
      maxLines: widget.maxLines ?? 3,
      overflow: TextOverflow.ellipsis,
    );
  }
}
