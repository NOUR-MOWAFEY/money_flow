import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class TotalBalanceHeroHeader extends StatelessWidget {
  const TotalBalanceHeroHeader({
    super.key,
    required this.activeEnvironmentsCount,
  });

  final int activeEnvironmentsCount;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: palette.primary.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            Icons.account_balance_wallet_rounded,
            size: 20,
            color: palette.primary,
          ),
        ),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              context.l10n.totalBalanceTitle,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: palette.textSecondary,
              ),
            ),
            CustomText(
              context.l10n.totalBalanceSubtitle,
              style: TextStyle(fontSize: 11, color: palette.textSubtle),
            ),
          ],
        ),
      ],
    );
  }
}
