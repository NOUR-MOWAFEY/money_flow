import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class BudgetHistoryChartLegend extends StatelessWidget {
  const BudgetHistoryChartLegend({super.key, required this.limitColor});

  final Color limitColor;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Row(
      children: [
        _LegendItem(
          color: limitColor.withValues(alpha: 0.55),
          label: l10n.budgetHistoryLegendLimit,
        ),
        const SizedBox(width: 14),
        _LegendItem(
          color: const Color(0xFF4E9F3D),
          label: l10n.budgetHistoryLegendOnTrack,
        ),
        const SizedBox(width: 14),
        _LegendItem(
          color: AppColors.error,
          label: l10n.budgetHistoryLegendNearOver,
        ),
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
