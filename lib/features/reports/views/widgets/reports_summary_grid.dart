import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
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
    final l10n = context.l10n;
    final change = statistics.spendingChangePercent;
    final savings = statistics.savingsRate;
    final isNetPositive = statistics.netCashFlow >= 0;

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ReportsStatTile(
                label: l10n.reportsAvgDailySpend,
                value: context.formatCurrency(
                  currency,
                  ReportsStatisticsHelper.formatAmount(
                    statistics.averageDailySpend,
                  ),
                ),
                icon: Icons.calendar_today_rounded,
                accentColor: palette.primary,
                subtitle: change == null
                    ? l10n.reportsOverDays(statistics.totalDays)
                    : l10n.reportsVsPrev(
                        change > 0 ? '↑' : '↓',
                        change.abs().toStringAsFixed(0),
                      ),
                subtitleColor: change == null
                    ? palette.textMuted
                    : (change > 0 ? AppColors.error : _positiveColor),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ReportsStatTile(
                label: l10n.reportsNetCashFlow,
                value: context.formatCurrency(
                  currency,
                  ReportsStatisticsHelper.formatAmount(
                    statistics.netCashFlow.abs(),
                  ),
                  sign: isNetPositive ? '+' : '-',
                ),
                icon: Icons.account_balance_wallet_rounded,
                accentColor: isNetPositive ? _positiveColor : AppColors.error,
                subtitle: savings == null
                    ? l10n.reportsNoIncomeLogged
                    : l10n.reportsSavingsPercent(savings.toStringAsFixed(0)),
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
                label: l10n.reportsTopCategory,
                value: statistics.topCategoryName != null
                    ? context.localizedCategoryTitle(
                        statistics.topCategoryName!,
                      )
                    : l10n.reportsNone,
                icon: Icons.pie_chart_rounded,
                accentColor: _warningColor,
                subtitle: statistics.topCategoryName == null
                    ? l10n.reportsNoExpensesYet
                    : context.formatCurrency(
                        currency,
                        ReportsStatisticsHelper.formatAmount(
                          statistics.topCategoryAmount,
                        ),
                      ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ReportsStatTile(
                label: l10n.reportsAvgExpense,
                value: context.formatCurrency(
                  currency,
                  ReportsStatisticsHelper.formatAmount(
                    statistics.averageExpense,
                  ),
                ),
                icon: Icons.receipt_long_rounded,
                accentColor: const Color(0xFF00ACC1),
                subtitle: l10n.reportsTransactionsCount(
                  statistics.expenseCount,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
