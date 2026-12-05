import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.onTap,
    this.title = '',
    this.height = 52,
    this.width = double.infinity,
    this.color,
    this.child,
    this.textSize,
    this.textColor,
  });
  final void Function()? onTap;
  final String title;
  final double height;
  final double width;
  final Color? color;
  final Widget? child;
  final double? textSize;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? Theme.of(context).primaryColor;
    final isDarkSurface =
        effectiveColor == AppColors.black1 ||
        effectiveColor == AppColors.bg ||
        effectiveColor == AppColors.black;
    final defaultTextColor = isDarkSurface
        ? AppColors.text
        : (effectiveColor.computeLuminance() > 0.5
              ? AppColors.bg
              : Colors.white);
    final effectiveTextColor = textColor ?? defaultTextColor;

    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,

      child: Container(
        decoration: BoxDecoration(
          color: effectiveColor,
          borderRadius: BorderRadius.circular(20),
        ),
        height: height,
        width: width,
        child:
            child ??
            Center(
              child: CustomText(
                title,
                color: effectiveTextColor,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: textSize ?? 14,
                ),
              ),
            ),
      ),
    );
  }
}
