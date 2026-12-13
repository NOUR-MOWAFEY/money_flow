import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class EnvironmentsSummaryCard extends StatelessWidget {
  const EnvironmentsSummaryCard({
    super.key,
    required this.totalBalance,
    required this.activeCount,
  });

  final double totalBalance;
  final int activeCount;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final currency = context.localizedCurrency(
      HiveService.getUserModel()?.defaultCurrency ?? 'EGP',
    );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: palette.subtleBorder,
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  context.l10n.envTotalIsolatedBalance,
                  style: TextStyle(
                    fontSize: 13,
                    color: palette.textMuted,
                  ),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: CustomText(
                    context.formatCurrency(
                      currency,
                      totalBalance.toStringAsFixed(2),
                    ),
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: palette.text,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: palette.primary.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: palette.primary.withValues(alpha: 0.4),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.layers_rounded,
                  size: 16,
                  color: palette.primary,
                ),
                const SizedBox(width: 6),
                CustomText(
                  context.l10n.envActiveCountLabel(activeCount),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: palette.text,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
