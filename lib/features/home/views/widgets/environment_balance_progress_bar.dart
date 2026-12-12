import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_progress_bar.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class EnvironmentBalanceProgressBar extends StatelessWidget {
  const EnvironmentBalanceProgressBar({
    super.key,
    required this.progress,
    required this.spentText,
    required this.envColor,
    required this.isClosed,
  });

  final double progress;
  final String spentText;
  final Color envColor;
  final bool isClosed;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final percentRemaining = (progress * 100).toStringAsFixed(0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomProgressBar(
          progress: progress,
          color: isClosed ? palette.textSubtle : envColor,
          height: 5,
          backgroundColor: palette.subtleFill,
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              'Spent: $spentText',
              style: TextStyle(
                fontSize: 11,
                color: palette.textSubtle,
              ),
            ),
            CustomText(
              '$percentRemaining% remaining',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: isClosed ? palette.textSubtle : envColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
