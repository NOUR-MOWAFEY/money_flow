import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/budget/data/models/budget_limit_item.dart';
import 'package:money_flow/features/budget/views/widgets/history/budget_history_progress_bar.dart';

class CategoryHistoryRow extends StatelessWidget {
  const CategoryHistoryRow({
    super.key,
    required this.item,
    required this.currency,
    required this.onTap,
  });

  final BudgetLimitItem item;
  final String currency;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconColor = item.iconColor ?? AppColors.primary;
    final statusColor = item.statusColor;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(item.icon, size: 15, color: iconColor),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        item.title,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      CustomText(
                        '$currency ${item.spent.toStringAsFixed(0)} / ${item.limit.toStringAsFixed(0)}',
                        color: Colors.white54,
                        style: const TextStyle(fontSize: 11),
                      ),
                    ],
                  ),
                ),
                CustomText(
                  '${item.percentage}%',
                  color: statusColor,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 4),
                const Icon(
                  Icons.chevron_right_rounded,
                  size: 16,
                  color: Colors.white38,
                ),
              ],
            ),
            const SizedBox(height: 6),
            BudgetHistoryProgressBar(
              progress: item.progress,
              color: statusColor,
              height: 5,
            ),
          ],
        ),
      ),
    );
  }
}
