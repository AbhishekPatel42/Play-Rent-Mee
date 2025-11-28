import 'package:flutter/material.dart';

class RMText extends StatelessWidget {
  final String? data;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final TextAlign? textAlign;
  final TextOverflow? textOverflow;
  final TextDecoration? textDecoration;
  final Color? textDecorationColor;
  final int? maxLines;

  const RMText(
      this.data, {
        super.key,
        this.color,
        this.fontSize,
        this.fontWeight,
        this.textAlign,
        this.textOverflow,
        this.textDecoration,
        this.textDecorationColor,
        this.maxLines,
      });

  @override
  Widget build(BuildContext context) {
    return Text(
      data ?? '',
      textAlign: textAlign ?? TextAlign.start,
      overflow: textOverflow,
      maxLines: maxLines,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        color: color ?? Theme.of(context).colorScheme.onSurface,
        fontSize: fontSize ?? 15,
        fontWeight: fontWeight ?? FontWeight.normal,
        decoration: textDecoration,
        decorationColor: textDecorationColor,
      ),
    );
  }
}
