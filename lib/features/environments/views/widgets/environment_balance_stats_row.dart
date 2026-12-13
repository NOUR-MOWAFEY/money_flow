import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/environments/views/widgets/environment_stat_item.dart';

class EnvironmentBalanceStatsRow extends StatelessWidget {
  const EnvironmentBalanceStatsRow({
    super.key,
    required this.environment,
    required this.totalSpent,
    required this.currency,
  });

  final EnvironmentModel environment;
  final double totalSpent;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final cardColor = Color(environment.colorValue);
    final isClosed = environment.isClosed;
    final l10n = context.l10n;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        EnvironmentStatItem(
          label: l10n.envAllocatedLabel,
          value: context.formatCurrency(
            currency,
            environment.initialAmount.toStringAsFixed(2),
          ),
        ),
        EnvironmentStatItem(
          label: l10n.envSpentLabel,
          value: context.formatCurrency(
            currency,
            totalSpent.toStringAsFixed(2),
          ),
          valueColor: AppColors.error,
        ),
        EnvironmentStatItem(
          label: l10n.envRemainingLabel,
          value: context.formatCurrency(
            currency,
            environment.currentBalance.toStringAsFixed(2),
          ),
          valueColor: isClosed ? context.palette.textMuted : cardColor,
        ),
      ],
    );
  }
}
