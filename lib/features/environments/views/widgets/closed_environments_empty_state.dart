import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/widgets/custom_empty_state.dart';

class ClosedEnvironmentsEmptyState extends StatelessWidget {
  const ClosedEnvironmentsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomEmptyState(
      icon: Icons.history_rounded,
      iconSize: 36,
      iconColor: Colors.white38,
      iconBackgroundColor: AppColors.black1,
      iconBorderColor: Colors.white.withValues(alpha: 0.08),
      title: 'No Closed Environments',
      titleStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      titleSpacing: 6,
      subtitle: 'Environments you settle or close will appear here.',
    );
  }
}
