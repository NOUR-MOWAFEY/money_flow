import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/widgets/custom_empty_state.dart';

class EnvironmentExpensesEmptyState extends StatelessWidget {
  const EnvironmentExpensesEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomEmptyState(
      icon: Icons.receipt_long_outlined,
      iconSize: 36,
      iconColor: Colors.white30,
      iconSpacing: 8,
      subtitle: 'No expenses recorded yet',
      subtitleStyle: const TextStyle(fontSize: 14),
      subtitleColor: Colors.white60,
      padding: const EdgeInsets.symmetric(vertical: 80),
      decoration: BoxDecoration(
        color: AppColors.black1,
        borderRadius: BorderRadius.circular(16),
      ),
      wrapInCenter: false,
    );
  }
}
