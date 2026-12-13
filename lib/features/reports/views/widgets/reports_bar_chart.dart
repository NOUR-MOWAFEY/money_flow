import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/reports/data/models/income_expense_bar_data.dart';
import 'package:money_flow/features/reports/views/widgets/reports_bar_chart_legend.dart';
import 'package:money_flow/features/reports/views/widgets/reports_card.dart';

class ReportsBarChart extends StatefulWidget {
  const ReportsBarChart({super.key, this.data});

  final List<IncomeExpenseBarData>? data;

  static const Color incomeColor = Color(0xFF4E9F3D);
  static Color get expenseColor => AppColors.primary;

  @override
  State<ReportsBarChart> createState() => _ReportsBarChartState();
}

class _ReportsBarChartState extends State<ReportsBarChart> {
  int touchedGroupIndex = -1;

  @override
  Widget build(BuildContext context) {
    final chartData = widget.data ?? const [];

    final double maxVal = chartData.fold<double>(
      0,
      (prev, e) => max(prev, max(e.income, e.expense)),
    );
    final double maxY = max(maxVal * 1.25, 10).ceilToDouble();

    return ReportsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            context.l10n.reportsIncomeAndExpenses,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: context.palette.text,
            ),
          ),

          const SizedBox(height: 6),

          ReportsBarChartLegend(
            incomeColor: ReportsBarChart.incomeColor,
            expenseColor: ReportsBarChart.expenseColor,
          ),

          const SizedBox(height: 24),

          SizedBox(
            height: 220,
            child: BarChart(
              BarChartData(
                maxY: maxY,
                barTouchData: _buildTouchData(chartData),
                titlesData: _buildTitlesData(chartData),
                borderData: FlBorderData(show: false),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: (maxY / 4).clamp(50, 1000).toDouble(),
                  getDrawingHorizontalLine: (_) => FlLine(
                    color: context.palette.subtleFill,
                    strokeWidth: 1,
                    dashArray: const [4, 4],
                  ),
                ),
                alignment: BarChartAlignment.spaceAround,
                barGroups: _buildBarGroups(chartData),
              ),
            ),
          ),
        ],
      ),
    );
  }

  BarTouchData _buildTouchData(List<IncomeExpenseBarData> chartData) {
    return BarTouchData(
      enabled: true,
      touchTooltipData: BarTouchTooltipData(
        getTooltipColor: (_) => context.palette.bg,
        tooltipMargin: 8,
        tooltipPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        getTooltipItem: (group, _, rod, rodIndex) {
          final item = chartData[group.x];
          final isIncome = rodIndex == 0;
          final title = isIncome
              ? context.l10n.historyIncome
              : context.l10n.txExpenses;
          final value = isIncome ? item.income : item.expense;
          final color = isIncome
              ? ReportsBarChart.incomeColor
              : ReportsBarChart.expenseColor;
          String currency = 'EGP';
          try {
            currency = HiveService.getUserModel()?.defaultCurrency ?? 'EGP';
          } catch (_) {}

          return BarTooltipItem(
            context.localizeDigits('${item.label}\n'),
            TextStyle(
              color: context.palette.textSecondary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
            children: [
              TextSpan(
                text:
                    '$title: ${context.formatCurrency(currency, value.toStringAsFixed(0))}',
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
      touchCallback: (event, response) {
        final nextIndex = response?.spot?.touchedBarGroupIndex ?? -1;
        if (touchedGroupIndex != nextIndex) {
          setState(() {
            touchedGroupIndex = nextIndex;
          });
        }
      },
    );
  }

  FlTitlesData _buildTitlesData(List<IncomeExpenseBarData> chartData) {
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
            if (index < 0 || index >= chartData.length) {
              return const SizedBox.shrink();
            }
            final isTouched = index == touchedGroupIndex;
            return SideTitleWidget(
              meta: meta,
              space: 8,
              child: CustomText(
                chartData[index].label,
                style: TextStyle(
                  color: isTouched
                      ? context.palette.text
                      : context.palette.textMuted,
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

  List<BarChartGroupData> _buildBarGroups(
    List<IncomeExpenseBarData> chartData,
  ) {
    return List.generate(chartData.length, (index) {
      final item = chartData[index];
      final isTouched = index == touchedGroupIndex;

      return BarChartGroupData(
        x: index,
        barsSpace: 4,
        barRods: [
          BarChartRodData(
            toY: item.income,
            color: isTouched
                ? ReportsBarChart.incomeColor.withValues(alpha: 0.8)
                : ReportsBarChart.incomeColor,
            width: 10,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
          ),
          BarChartRodData(
            toY: item.expense,
            color: isTouched
                ? ReportsBarChart.expenseColor.withValues(alpha: 0.8)
                : ReportsBarChart.expenseColor,
            width: 10,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
          ),
        ],
      );
    });
  }
}
