import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/reports/data/models/reports_statistics.dart';
import 'package:money_flow/features/reports/data/reports_statistics_helper.dart';
import 'package:money_flow/features/reports/views/widgets/reports_card.dart';

class ReportsHighlightsCard extends StatelessWidget {
  const ReportsHighlightsCard({
    super.key,
    required this.statistics,
    required this.currency,
  });

  final ReportsStatistics statistics;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ReportsCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            l10n.reportsPeriodHighlights,
            color: context.palette.text,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _HighlightRow(
            icon: Icons.trending_up_rounded,
            color: AppColors.error,
            label: l10n.reportsHighestSpendDay,
            value: statistics.peakDayLabel == null
                ? l10n.reportsNoExpenses
                : '${statistics.peakDayLabel} (${context.formatCurrency(currency, ReportsStatisticsHelper.formatAmount(statistics.peakDayAmount))})',
          ),
          Divider(height: 22, color: context.palette.divider),
          _HighlightRow(
            icon: Icons.bolt_rounded,
            color: const Color(0xFFE5A93C),
            label: l10n.reportsLargestExpense,
            value: statistics.largestExpenseTitle == null
                ? l10n.reportsNoExpenses
                : '${context.localizedCategoryTitle(statistics.largestExpenseTitle!)} (${context.formatCurrency(currency, ReportsStatisticsHelper.formatAmount(statistics.largestExpenseAmount))})',
          ),
          Divider(height: 22, color: context.palette.divider),
          _HighlightRow(
            icon: Icons.verified_rounded,
            color: const Color(0xFF4E9F3D),
            label: l10n.reportsNoSpendDays,
            value: l10n.reportsDaysRatio(
              statistics.noSpendDays,
              statistics.totalDays,
            ),
          ),
        ],
      ),
    );
  }
}

class _HighlightRow extends StatelessWidget {
  const _HighlightRow({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      children: [
        CircleAvatar(
          radius: 15,
          backgroundColor: color.withValues(alpha: 0.16),
          child: Icon(icon, size: 16, color: color),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: TextStyle(fontSize: 13, color: palette.textSecondary),
          ),
        ),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            context.localizeDigits(value),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: palette.text,
            ),
          ),
        ),
      ],
    );
  }
}
