import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_progress_bar.dart';

class BudgetHistoryProgressBar extends StatelessWidget {
  const BudgetHistoryProgressBar({
    super.key,
    required this.progress,
    required this.color,
    this.height = 7,
  });

  final double progress;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    return CustomProgressBar(
      progress: progress,
      color: color,
      height: height,
    );
  }
}
