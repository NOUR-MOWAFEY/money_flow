import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_empty_state.dart';

class BudgetHistoryEmptyState extends StatelessWidget {
  const BudgetHistoryEmptyState({
    super.key,
    required this.icon,
    required this.message,
  });

  final IconData icon;
  final String message;

  @override
  Widget build(BuildContext context) {
    return CustomEmptyState(
      icon: icon,
      iconSize: 48,
      iconColor: Colors.white24,
      iconSpacing: 14,
      subtitle: message,
      subtitleStyle: const TextStyle(fontSize: 15, height: 1.45),
      height: MediaQuery.sizeOf(context).height - 280,
    );
  }
}
