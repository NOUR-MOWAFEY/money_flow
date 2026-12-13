import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/stat_metric_item.dart';
import 'package:money_flow/features/reports/data/reports_statistics_helper.dart';
import 'package:money_flow/features/reports/views/widgets/reports_card.dart';

class CategoryNetsSummaryBar extends StatelessWidget {
  const CategoryNetsSummaryBar({
    super.key,
    required this.totalNetIncome,
    required this.totalNetExpense,
    required this.currency,
  });

  final double totalNetIncome;
  final double totalNetExpense;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ReportsCard(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Expanded(
            child: StatMetricItem(
              label: l10n.reportsNetIncome,
              value: context.formatCurrency(
                currency,
                ReportsStatisticsHelper.formatAmount(totalNetIncome),
                sign: '+',
              ),
              color: const Color(0xFF4E9F3D),
              icon: Icons.arrow_downward_rounded,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: StatMetricItem(
              label: l10n.reportsNetExpenses,
              value: context.formatCurrency(
                currency,
                ReportsStatisticsHelper.formatAmount(totalNetExpense),
                sign: '-',
              ),
              color: AppColors.error,
              icon: Icons.arrow_upward_rounded,
            ),
          ),
        ],
      ),
    );
  }
}
