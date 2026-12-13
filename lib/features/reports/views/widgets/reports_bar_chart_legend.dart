import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class ReportsBarChartLegend extends StatelessWidget {
  const ReportsBarChartLegend({
    super.key,
    required this.incomeColor,
    required this.expenseColor,
  });

  final Color incomeColor;
  final Color expenseColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _LegendItem(color: incomeColor, label: context.l10n.historyIncome),
        const SizedBox(width: 12),
        _LegendItem(color: expenseColor, label: context.l10n.historyExpenses),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(width: 5),
        CustomText(
          label,
          color: context.palette.textSecondary,
          style: TextStyle(
            fontSize: 12,
            color: context.palette.textSecondary,
          ),
        ),
      ],
    );
  }
}
