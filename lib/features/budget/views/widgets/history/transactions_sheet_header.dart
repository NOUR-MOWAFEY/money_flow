import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/budget/data/models/budget_limit_item.dart';

class TransactionsSheetHeader extends StatelessWidget {
  const TransactionsSheetHeader({
    super.key,
    required this.item,
    required this.periodLabel,
    required this.currency,
  });

  final BudgetLimitItem item;
  final String periodLabel;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final accentColor = item.iconColor ?? palette.primary;

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: accentColor.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(item.icon, size: 20, color: accentColor),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                context.localizedCategoryTitle(item.title),
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              CustomText(
                '$periodLabel • ${context.formatCurrencyRatio(currency, item.spent.toStringAsFixed(0), item.limit.toStringAsFixed(0))}',
                color: palette.textMuted,
                style: const TextStyle(fontSize: 12),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: item.statusColor.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(8),
          ),
          child: CustomText(
            '${item.percentage}%',
            color: item.statusColor,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
