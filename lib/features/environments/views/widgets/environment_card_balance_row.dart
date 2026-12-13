import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class EnvironmentCardBalanceRow extends StatelessWidget {
  const EnvironmentCardBalanceRow({
    super.key,
    required this.currency,
    required this.currentBalance,
    required this.initialAmount,
    required this.isClosed,
  });

  final String currency;
  final double currentBalance;
  final double initialAmount;
  final bool isClosed;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              l10n.envRemainingLabel,
              style: TextStyle(
                fontSize: 11,
                color: palette.textMuted,
              ),
            ),
            const SizedBox(height: 2),
            CustomText(
              context.formatCurrency(currency, currentBalance.toStringAsFixed(2)),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isClosed ? palette.textMuted : palette.text,
              ),
            ),
          ],
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            CustomText(
              l10n.envAllocatedLabel,
              style: TextStyle(
                fontSize: 11,
                color: palette.textMuted,
              ),
            ),
            const SizedBox(height: 2),
            CustomText(
              context.formatCurrency(currency, initialAmount.toStringAsFixed(2)),
              style: TextStyle(
                fontSize: 14,
                color: palette.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
