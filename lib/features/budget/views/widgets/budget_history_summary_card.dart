import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/stat_metric_item.dart';
import 'package:money_flow/features/budget/data/models/budget_history_summary.dart';
import 'package:money_flow/features/budget/data/models/budget_period.dart';
import 'package:money_flow/features/budget/views/widgets/history/summary_within_budget_badge.dart';

class BudgetHistorySummaryCard extends StatelessWidget {
  const BudgetHistorySummaryCard({
    super.key,
    required this.summary,
    required this.currency,
    required this.periodType,
  });

  final BudgetHistorySummary summary;
  final String currency;
  final BudgetPeriod periodType;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final countText = periodType == BudgetPeriod.monthly
        ? l10n.budgetHistoryMonthsTracked(summary.totalPeriods)
        : l10n.budgetHistoryWeeksTracked(summary.totalPeriods);
    final isNetPositive = summary.totalNetSaved >= 0;
    final netColor =
        isNetPositive ? const Color(0xFF4E9F3D) : AppColors.error;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.subtleBorder),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                countText,
                color: palette.textSecondary,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SummaryWithinBudgetBadge(
                onTrackPeriods: summary.onTrackPeriods,
                totalPeriods: summary.totalPeriods,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: palette.divider, height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: StatMetricItem(
                  label: l10n.budgetHistoryAvgSpent(summary.averagePercentage),
                  value: context.formatCurrency(
                    currency,
                    summary.averageSpent.toStringAsFixed(0),
                  ),
                  color: palette.loadingIndicator,
                  icon: Icons.bar_chart_rounded,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                ),
              ),
              Container(width: 1, height: 36, color: palette.divider),
              Expanded(
                child: StatMetricItem(
                  label: isNetPositive
                      ? l10n.budgetHistoryNetUnderLimit
                      : l10n.budgetHistoryNetOverLimit,
                  value: context.formatCurrency(
                    currency,
                    summary.totalNetSaved.abs().toStringAsFixed(0),
                    sign: isNetPositive ? '+' : '-',
                  ),
                  color: netColor,
                  icon: isNetPositive
                      ? Icons.savings_outlined
                      : Icons.warning_amber_rounded,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
