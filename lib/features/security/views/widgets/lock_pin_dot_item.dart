import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';

/// Single circular PIN indicator dot.
class LockPinDotItem extends StatelessWidget {
  const LockPinDotItem({
    super.key,
    required this.isFilled,
    required this.isError,
  });

  final bool isFilled;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    final activeColor = isError
        ? AppColors.error
        : isFilled
        ? primaryColor
        : AppColors.black2;
    final borderColor = isError
        ? AppColors.error
        : isFilled
        ? primaryColor
        : Colors.white.withAlpha(40);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      margin: const EdgeInsets.symmetric(horizontal: 8),
      width: isFilled ? 16 : 12,
      height: isFilled ? 16 : 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: activeColor,
        border: Border.all(color: borderColor, width: 1.5),
        boxShadow: isFilled && !isError
            ? [
                BoxShadow(
                  color: primaryColor.withAlpha(120),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
    );
  }
}
