import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';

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
    final localizedText = context.localizeDigits(text);

    return isFlexible
        ? Flexible(
            child: Text(
              localizedText,
              maxLines: maxLines,
              style: effectiveStyle,
              textAlign: textAlign,
            ),
          )
        : Text(
            localizedText,
            maxLines: maxLines,
            style: effectiveStyle,
            textAlign: textAlign,
          );
  }
}
