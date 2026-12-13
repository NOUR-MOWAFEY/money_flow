import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/budget/data/models/budget_period_history.dart';

class PeriodCardHeader extends StatelessWidget {
  const PeriodCardHeader({
    super.key,
    required this.period,
    required this.statusColor,
    required this.hasBreakdown,
    required this.isExpanded,
  });

  final BudgetPeriodHistory period;
  final Color statusColor;
  final bool hasBreakdown;
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      children: [
        Expanded(
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 4,
            children: [
              CustomText(
                period.label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (period.isCurrent)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: palette.primary.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: palette.primary.withValues(alpha: 0.5),
                    ),
                  ),
                  child: CustomText(
                    context.l10n.budgetHistoryCurrentBadge,
                    color: palette.primary,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: statusColor.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: statusColor.withValues(alpha: 0.35)),
          ),
          child: CustomText(
            '${period.percentage}% • ${period.localizedStatusLabel(context.l10n)}',
            color: statusColor,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold),
          ),
        ),
        if (hasBreakdown) ...[
          const SizedBox(width: 6),
          Icon(
            isExpanded
                ? Icons.keyboard_arrow_up_rounded
                : Icons.keyboard_arrow_down_rounded,
            color: palette.textMuted,
            size: 20,
          ),
        ],
      ],
    );
  }
}
