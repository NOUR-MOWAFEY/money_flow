import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class MainBalanceHistoryFooter extends StatelessWidget {
  const MainBalanceHistoryFooter({
    super.key,
    required this.transactionCount,
    required this.onTap,
  });

  final int transactionCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.history_rounded,
                    size: 16,
                    color: palette.textMuted,
                  ),
                  const SizedBox(width: 8),
                  CustomText(
                    '$transactionCount ${transactionCount == 1 ? 'transaction' : 'transactions'} recorded',
                    style: TextStyle(
                      fontSize: 12,
                      color: palette.textMuted,
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  CustomText(
                    'View History',
                    color: palette.primary,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 16,
                    color: palette.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
