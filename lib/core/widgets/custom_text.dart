import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';

class CustomText extends StatelessWidget {
  const CustomText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.isFlexible = false,
    this.maxLines,
    this.color,
  });
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final bool isFlexible;
  final int? maxLines;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? style?.color ?? context.palette.text;
    final effectiveStyle =
        style?.copyWith(color: effectiveColor) ??
        TextStyle(color: effectiveColor);

    return isFlexible
        ? Flexible(
            child: Text(
              text,
              maxLines: maxLines,
              style: effectiveStyle,
              textAlign: textAlign,
            ),
          )
        : Text(
            text,
            maxLines: maxLines,
            style: effectiveStyle,
            textAlign: textAlign,
          );
  }
}
