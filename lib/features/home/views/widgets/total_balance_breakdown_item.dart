import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class TotalBalanceBreakdownItem extends StatelessWidget {
  const TotalBalanceBreakdownItem({
    super.key,
    required this.dotColor,
    required this.title,
    required this.percentage,
    required this.amount,
  });

  final Color dotColor;
  final String title;
  final String percentage;
  final String amount;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
            Expanded(
              child: CustomText(
                title,
                style: TextStyle(
                  fontSize: 12,
                  color: palette.textMuted,
                ),
                maxLines: 1,
              ),
            ),
            CustomText(
              percentage,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: palette.textSubtle,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: CustomText(
            amount,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: palette.text,
            ),
          ),
        ),
      ],
    );
  }
}
