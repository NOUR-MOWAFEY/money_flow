import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/budget/data/models/budget_period_history.dart';
import 'package:money_flow/l10n/app_localizations.dart';

class BudgetHistoryChartHelper {
  static const Color limitColor = Color(0xFF4A90D9);

  static BarTouchData buildTouchData({
    required List<BudgetPeriodHistory> chartPeriods,
    required String currency,
    required ValueChanged<int> onTouchIndexChanged,
    AppLocalizations? l10n,
  }) {
    final strings = l10n ?? currentAppLocalizations();
    return BarTouchData(
      enabled: true,
      touchTooltipData: BarTouchTooltipData(
        getTooltipColor: (_) => AppColors.bg,
        tooltipMargin: 8,
        tooltipPadding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        getTooltipItem: (group, _, rod, rodIndex) {
          final item = chartPeriods[group.x];
          final isLimit = rodIndex == 0;
          final label = isLimit
              ? strings.budgetHistoryTooltipLimit
              : strings.budgetHistoryTooltipSpent(item.percentage);
          final value = isLimit ? item.totalLimit : item.totalSpent;
          final color = isLimit ? limitColor : item.statusColor;

          return BarTooltipItem(
            '${formatDigitsForLocale(item.label, strings)}\n',
            TextStyle(
              color: AppColors.palette.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
            children: [
              TextSpan(
                text: formatDigitsForLocale(
                  '$label: ${formatCurrencyAmount(currency, value.toStringAsFixed(0), l10n: strings)}',
                  strings,
                ),
                style: TextStyle(
                  color: color,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          );
        },
      ),
      touchCallback: (_, response) {
        onTouchIndexChanged(response?.spot?.touchedBarGroupIndex ?? -1);
      },
    );
  }

  static FlTitlesData buildTitlesData({
    required List<BudgetPeriodHistory> chartPeriods,
    required int touchedGroupIndex,
  }) {
    return FlTitlesData(
      topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
      bottomTitles: AxisTitles(
        sideTitles: SideTitles(
          showTitles: true,
          reservedSize: 28,
          getTitlesWidget: (value, meta) {
            final index = value.toInt();
            if (index < 0 || index >= chartPeriods.length) {
              return const SizedBox.shrink();
            }
            final isTouched = index == touchedGroupIndex;
            return SideTitleWidget(
              meta: meta,
              space: 8,
              child: CustomText(
                chartPeriods[index].shortLabel,
                color: isTouched
                    ? AppColors.palette.text
                    : AppColors.palette.textMuted,
                style: TextStyle(
                  fontWeight: isTouched ? FontWeight.bold : FontWeight.normal,
                  fontSize: 12,
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  static List<BarChartGroupData> buildBarGroups({
    required List<BudgetPeriodHistory> chartPeriods,
    required int touchedGroupIndex,
  }) {
    return List.generate(chartPeriods.length, (index) {
      final period = chartPeriods[index];
      final isTouched = index == touchedGroupIndex;
      return BarChartGroupData(
        x: index,
        barsSpace: 4,
        barRods: [
          BarChartRodData(
            toY: period.totalLimit,
            color: limitColor.withValues(alpha: isTouched ? 0.55 : 0.4),
            width: 10,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
          ),
          BarChartRodData(
            toY: period.totalSpent,
            color: isTouched
                ? period.statusColor.withValues(alpha: 0.85)
                : period.statusColor,
            width: 10,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
          ),
        ],
      );
    });
  }
}
