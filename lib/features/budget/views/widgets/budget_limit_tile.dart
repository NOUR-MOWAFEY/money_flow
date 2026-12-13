import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_progress_bar.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/budget/data/models/budget_limit_item.dart';
import 'package:money_flow/features/budget/data/models/budget_period.dart';

class BudgetLimitTile extends StatelessWidget {
  const BudgetLimitTile({
    super.key,
    required this.item,
    this.currency,
    this.onTap,
  });

  final BudgetLimitItem item;
  final String? currency;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = item.statusColor;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _CategoryIcon(icon: item.icon, color: item.iconColor),
              const SizedBox(width: 12),
              Expanded(
                child: _CategoryInfo(
                  title: item.title,
                  spent: item.spent,
                  limit: item.limit,
                  period: item.period,
                  currency: currency,
                ),
              ),
              _PercentageBadge(percentage: item.percentage, color: color),
            ],
          ),
          const SizedBox(height: 10),
          CustomProgressBar(
            progress: item.progress,
            color: color,
            height: 8,
            showShadow: true,
          ),
        ],
      ),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  const _CategoryIcon({required this.icon, this.color});

  final IconData icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final iconColor = color ?? context.palette.primary;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: iconColor.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, size: 18, color: iconColor),
    );
  }
}

class _CategoryInfo extends StatelessWidget {
  const _CategoryInfo({
    required this.title,
    required this.spent,
    required this.limit,
    required this.period,
    this.currency,
  });

  final String title;
  final double spent;
  final double limit;
  final BudgetPeriod period;
  final String? currency;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final effectiveCurrency = context.localizedCurrency(
      currency ?? (HiveService.getUserModel()?.defaultCurrency ?? 'EGP'),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          context.localizedCategoryTitle(title),
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: palette.text,
          ),
        ),
        const SizedBox(height: 2),
        CustomText(
          '${context.formatCurrencyRatio(effectiveCurrency, spent.toStringAsFixed(0), limit.toStringAsFixed(0))} • ${period.localizedTitle(context.l10n)}',
          style: TextStyle(
            fontSize: 12,
            color: palette.textMuted,
          ),
        ),
      ],
    );
  }
}

class _PercentageBadge extends StatelessWidget {
  const _PercentageBadge({required this.percentage, required this.color});

  final int percentage;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: CustomText(
        '$percentage%',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}
