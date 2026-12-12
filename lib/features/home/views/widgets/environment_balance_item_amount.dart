import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class EnvironmentBalanceItemAmount extends StatelessWidget {
  const EnvironmentBalanceItemAmount({
    super.key,
    required this.currentBalance,
    required this.initialAmount,
    required this.currency,
    required this.isHidden,
    required this.isClosed,
  });

  final double currentBalance;
  final double initialAmount;
  final String currency;
  final bool isHidden;
  final bool isClosed;

  @override
  Widget build(BuildContext context) {
    final balanceText = isHidden
        ? '$currency ••••••'
        : '$currency ${currentBalance.toStringAsFixed(2)}';
    final initialText = isHidden
        ? '$currency ••••••'
        : '$currency ${initialAmount.toStringAsFixed(2)}';

    final palette = context.palette;
    final amountColor = isClosed ? palette.textMuted : palette.text;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        CustomText(
          balanceText,
          color: amountColor,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: amountColor,
          ),
        ),
        const SizedBox(height: 2),
        CustomText(
          'of $initialText',
          color: palette.textSubtle,
          style: TextStyle(fontSize: 11, color: palette.textSubtle),
        ),
      ],
    );
  }
}
