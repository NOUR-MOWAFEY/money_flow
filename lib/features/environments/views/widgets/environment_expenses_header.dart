import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class EnvironmentExpensesHeader extends StatelessWidget {
  const EnvironmentExpensesHeader({
    super.key,
    required this.count,
  });

  final int count;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          'Expenses Activity',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: palette.text,
          ),
        ),
        CustomText(
          '$count records',
          style: TextStyle(
            fontSize: 12,
            color: palette.textMuted,
          ),
        ),
      ],
    );
  }
}
