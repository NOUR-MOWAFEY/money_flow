import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class BudgetHistoryChartLegend extends StatelessWidget {
  const BudgetHistoryChartLegend({super.key, required this.limitColor});

  final Color limitColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _LegendItem(
          color: limitColor.withValues(alpha: 0.55),
          label: 'Budget Limit',
        ),
        const SizedBox(width: 14),
        const _LegendItem(color: Color(0xFF4E9F3D), label: 'On Track'),
        const SizedBox(width: 14),
        const _LegendItem(color: AppColors.error, label: 'Near / Over'),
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
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
