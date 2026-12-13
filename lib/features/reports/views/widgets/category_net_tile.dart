import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/reports/data/models/category_net_item.dart';
import 'package:money_flow/features/reports/data/reports_statistics_helper.dart';

class CategoryNetTile extends StatelessWidget {
  const CategoryNetTile({
    super.key,
    required this.item,
    required this.currency,
  });

  final CategoryNetItem item;
  final String currency;

  static const _incomeColor = Color(0xFF4E9F3D);

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isPositive = item.isNetIncome;
    final amountColor = isPositive ? _incomeColor : AppColors.error;
    final sign = isPositive ? '+' : '-';
    final netText = context.formatCurrency(
      currency,
      ReportsStatisticsHelper.formatAmount(item.netAmount.abs()),
      sign: sign,
    );

    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: item.color.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(item.icon, size: 18, color: item.color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.localizedCategoryTitle(item.title),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: palette.text,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                context.localizeDigits(_subtitle(context)),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12, color: palette.textMuted),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        CustomText(
          netText,
          color: amountColor,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  String _subtitle(BuildContext context) {
    final l10n = context.l10n;
    final countLabel = l10n.reportsTransactionCount(item.transactionCount);
    if (item.totalIncome > 0 && item.totalExpense > 0) {
      final inc = ReportsStatisticsHelper.formatAmount(item.totalIncome);
      final exp = ReportsStatisticsHelper.formatAmount(item.totalExpense);
      return '+$inc • -$exp';
    }
    final netLabel = item.isNetIncome
        ? l10n.reportsNetIncome
        : l10n.reportsNetExpense;
    return '$netLabel • $countLabel';
  }
}
