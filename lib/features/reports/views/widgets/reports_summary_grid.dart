import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/features/reports/data/models/reports_statistics.dart';
import 'package:money_flow/features/reports/data/reports_statistics_helper.dart';
import 'package:money_flow/features/reports/views/widgets/reports_stat_tile.dart';

class ReportsSummaryGrid extends StatelessWidget {
  const ReportsSummaryGrid({
    super.key,
    required this.statistics,
    required this.currency,
  });

  final ReportsStatistics statistics;
  final String currency;

  static const _positiveColor = Color(0xFF4E9F3D);
  static const _warningColor = Color(0xFFE5A93C);

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final change = statistics.spendingChangePercent;
    final savings = statistics.savingsRate;
    final isNetPositive = statistics.netCashFlow >= 0;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ReportsStatTile(
                label: 'Avg Daily Spend',
                value:
                    '$currency ${ReportsStatisticsHelper.formatAmount(statistics.averageDailySpend)}',
                icon: Icons.calendar_today_rounded,
                accentColor: palette.primary,
                subtitle: change == null
                    ? 'Over ${statistics.totalDays} days'
                    : '${change > 0 ? '↑' : '↓'} ${change.abs().toStringAsFixed(0)}% vs prev',
                subtitleColor: change == null
                    ? palette.textMuted
                    : (change > 0 ? AppColors.error : _positiveColor),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ReportsStatTile(
                label: 'Net Cash Flow',
                value:
                    '${isNetPositive ? '+' : '-'}$currency ${ReportsStatisticsHelper.formatAmount(statistics.netCashFlow.abs())}',
                icon: Icons.account_balance_wallet_rounded,
                accentColor: isNetPositive ? _positiveColor : AppColors.error,
                subtitle: savings == null
                    ? 'No income logged'
                    : 'Savings: ${savings.toStringAsFixed(0)}%',
                subtitleColor: savings != null && savings >= 0
                    ? _positiveColor
                    : palette.textMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ReportsStatTile(
                label: 'Top Category',
                value: statistics.topCategoryName ?? 'None',
                icon: Icons.pie_chart_rounded,
                accentColor: _warningColor,
                subtitle: statistics.topCategoryName == null
                    ? 'No expenses yet'
                    : '$currency ${ReportsStatisticsHelper.formatAmount(statistics.topCategoryAmount)}',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ReportsStatTile(
                label: 'Avg Expense',
                value:
                    '$currency ${ReportsStatisticsHelper.formatAmount(statistics.averageExpense)}',
                icon: Icons.receipt_long_rounded,
                accentColor: const Color(0xFF00ACC1),
                subtitle: '${statistics.expenseCount} transactions',
              ),
            ),
          ],
        ),
      ],
    );
  }
}
