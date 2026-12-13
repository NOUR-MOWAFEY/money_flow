import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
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
    final l10n = context.l10n;
    final diffText = period.isOverBudget
        ? l10n.budgetHistoryOver(
            context.formatCurrency(
              currency,
              period.remainingAmount.abs().toStringAsFixed(0),
            ),
          )
        : l10n.budgetHistoryLeft(
            context.formatCurrency(
              currency,
              period.remainingAmount.toStringAsFixed(0),
            ),
          );
    final diffColor =
        period.isOverBudget ? AppColors.error : const Color(0xFF4E9F3D);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomText(
          context.formatCurrencyRatio(
            currency,
            period.totalSpent.toStringAsFixed(0),
            period.totalLimit.toStringAsFixed(0),
          ),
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
