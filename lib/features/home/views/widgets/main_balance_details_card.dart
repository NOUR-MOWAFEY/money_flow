import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/stat_metric_item.dart';
import 'package:money_flow/features/home/views/widgets/main_balance_header.dart';
import 'package:money_flow/features/home/views/widgets/main_balance_history_footer.dart';

class MainBalanceDetailsCard extends StatelessWidget {
  const MainBalanceDetailsCard({
    super.key,
    required this.mainBalance,
    required this.currency,
    required this.totalIncome,
    required this.totalExpense,
    required this.transactionCount,
    required this.isHidden,
    this.onTapHistory,
  });

  final double mainBalance;
  final String currency;
  final double totalIncome;
  final double totalExpense;
  final int transactionCount;
  final bool isHidden;
  final VoidCallback? onTapHistory;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final balanceText = isHidden
        ? context.formatCurrency(currency, '••••••')
        : context.formatCurrency(
            currency,
            mainBalance.abs().toStringAsFixed(2),
            sign: mainBalance < 0 ? '-' : '',
          );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: palette.subtleBorder,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const MainBalanceHeader(),
          const SizedBox(height: 16),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: CustomText(
              balanceText,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: mainBalance < 0 ? AppColors.error : palette.text,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Divider(color: palette.divider, height: 1),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: StatMetricItem(
                  label: context.l10n.totalBalanceTotalInflow,
                  value: isHidden
                      ? '••••••'
                      : context.formatCurrency(
                          currency,
                          totalIncome.toStringAsFixed(2),
                          sign: '+',
                        ),
                  color: Colors.green,
                  icon: Icons.arrow_downward_rounded,
                ),
              ),
              Container(
                height: 36,
                width: 1,
                color: palette.divider,
                margin: const EdgeInsets.symmetric(horizontal: 8),
              ),
              Expanded(
                child: StatMetricItem(
                  label: context.l10n.totalBalanceTotalOutflow,
                  value: isHidden
                      ? '••••••'
                      : context.formatCurrency(
                          currency,
                          totalExpense.toStringAsFixed(2),
                          sign: '-',
                        ),
                  color: Colors.redAccent,
                  icon: Icons.arrow_upward_rounded,
                ),
              ),
            ],
          ),
          if (onTapHistory != null) ...[
            const SizedBox(height: 14),
            Divider(color: palette.divider, height: 1),
            const SizedBox(height: 10),
            MainBalanceHistoryFooter(
              transactionCount: transactionCount,
              onTap: onTapHistory!,
            ),
          ],
        ],
      ),
    );
  }
}
