import 'dart:math';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/budget/data/models/budget_period_history.dart';
import 'package:money_flow/features/budget/views/widgets/history/budget_history_chart_helper.dart';
import 'package:money_flow/features/budget/views/widgets/history/budget_history_chart_legend.dart';

class BudgetHistoryChart extends StatefulWidget {
  const BudgetHistoryChart({
    super.key,
    required this.periods,
    required this.currency,
  });

  final List<BudgetPeriodHistory> periods;
  final String currency;

  @override
  State<BudgetHistoryChart> createState() => _BudgetHistoryChartState();
}

class _BudgetHistoryChartState extends State<BudgetHistoryChart> {
  int _touchedGroupIndex = -1;

  @override
  Widget build(BuildContext context) {
    final chartPeriods = widget.periods.take(6).toList().reversed.toList();
    if (chartPeriods.isEmpty) {
      return const SizedBox.shrink();
    }

    final maxVal = chartPeriods.fold<double>(
      0,
      (prev, p) => max(prev, max(p.totalLimit, p.totalSpent)),
    );
    final maxY = max(maxVal * 1.25, 10).ceilToDouble();

    final palette = context.palette;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.subtleBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            context.l10n.budgetHistorySpentVsLimit,
            color: palette.text,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const BudgetHistoryChartLegend(
            limitColor: BudgetHistoryChartHelper.limitColor,
          ),
          const SizedBox(height: 22),
          SizedBox(
            height: 200,
            child: BarChart(
              BarChartData(
                maxY: maxY,
                barTouchData: BudgetHistoryChartHelper.buildTouchData(
                  chartPeriods: chartPeriods,
                  currency: widget.currency,
                  l10n: context.l10n,
                  onTouchIndexChanged: (index) {
                    if (_touchedGroupIndex != index) {
                      setState(() => _touchedGroupIndex = index);
                    }
                  },
                ),
                titlesData: BudgetHistoryChartHelper.buildTitlesData(
                  chartPeriods: chartPeriods,
                  touchedGroupIndex: _touchedGroupIndex,
                ),
                borderData: FlBorderData(show: false),
                gridData: FlGridData(
                  show: true,
                  drawVerticalLine: false,
                  horizontalInterval: max(maxY / 4, 1.0),
                  getDrawingHorizontalLine: (_) => FlLine(
                    color: palette.subtleFill,
                    strokeWidth: 1,
                    dashArray: const [4, 4],
                  ),
                ),
                alignment: BarChartAlignment.spaceAround,
                barGroups: BudgetHistoryChartHelper.buildBarGroups(
                  chartPeriods: chartPeriods,
                  touchedGroupIndex: _touchedGroupIndex,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
