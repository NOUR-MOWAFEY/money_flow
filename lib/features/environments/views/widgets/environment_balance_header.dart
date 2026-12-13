import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_progress_bar.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/environments/views/widgets/environment_add_funds_button.dart';
import 'package:money_flow/features/environments/views/widgets/environment_balance_stats_row.dart';

class EnvironmentBalanceHeader extends StatelessWidget {
  const EnvironmentBalanceHeader({
    super.key,
    required this.environment,
    required this.totalSpent,
    this.onAddFunds,
  });

  final EnvironmentModel environment;
  final double totalSpent;
  final VoidCallback? onAddFunds;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final currency = context.localizedCurrency(
      HiveService.getUserModel()?.defaultCurrency ?? 'EGP',
    );
    final cardColor = Color(environment.colorValue);
    final isClosed = environment.isClosed;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isClosed
              ? palette.subtleBorder
              : cardColor.withValues(alpha: 0.4),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomText(
                isClosed
                    ? context.l10n.envFinalBalanceClosed
                    : context.l10n.homeCurrentBalance,
                style: TextStyle(
                  fontSize: 13,
                  color: palette.textMuted,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (isClosed)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: palette.subtleFill,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: CustomText(
                    context.l10n.envClosed,
                    style: TextStyle(
                      fontSize: 11,
                      color: palette.textMuted,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              else if (onAddFunds != null)
                EnvironmentAddFundsButton(onTap: onAddFunds!),
            ],
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: CustomText(
              context.formatCurrency(
                currency,
                environment.currentBalance.toStringAsFixed(2),
              ),
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: isClosed ? palette.textMuted : palette.text,
              ),
            ),
          ),
          const SizedBox(height: 16),
          CustomProgressBar(
            progress: environment.progress,
            color: isClosed ? palette.textSubtle : cardColor,
            height: 8,
            borderRadius: 8,
            backgroundColor: palette.subtleFill,
          ),
          const SizedBox(height: 16),
          EnvironmentBalanceStatsRow(
            environment: environment,
            totalSpent: totalSpent,
            currency: currency,
          ),
        ],
      ),
    );
  }
}
