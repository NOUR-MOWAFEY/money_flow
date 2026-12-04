import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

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
    return SizedBox(
      height: MediaQuery.sizeOf(context).height - 280,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: Colors.white24),
            const SizedBox(height: 14),
            CustomText(
              message,
              color: Colors.white54,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 15, height: 1.45),
            ),
          ],
        ),
      ),
    );
  }
}
