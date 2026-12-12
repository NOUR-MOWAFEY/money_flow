import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/budget/data/models/budget_period_history.dart';

class PeriodTotalsRow extends StatelessWidget {
  const PeriodTotalsRow({
    super.key,
    required this.period,
    required this.currency,
  });

  final BudgetPeriodHistory period;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final diffText = period.isOverBudget
        ? '$currency ${period.remainingAmount.abs().toStringAsFixed(0)} over'
        : '$currency ${period.remainingAmount.toStringAsFixed(0)} left';
    final diffColor =
        period.isOverBudget ? AppColors.error : const Color(0xFF4E9F3D);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          '$currency ${period.totalSpent.toStringAsFixed(0)} / ${period.totalLimit.toStringAsFixed(0)}',
          color: context.palette.textSecondary,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
        CustomText(
          diffText,
          color: diffColor,
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
