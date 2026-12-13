import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class SummaryWithinBudgetBadge extends StatelessWidget {
  const SummaryWithinBudgetBadge({
    super.key,
    required this.onTrackPeriods,
    required this.totalPeriods,
  });

  final int onTrackPeriods;
  final int totalPeriods;

  static const Color _green = Color(0xFF4E9F3D);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _green.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: _green.withValues(alpha: 0.35)),
      ),
      child: CustomText(
        context.l10n.budgetHistoryWithinBudget(onTrackPeriods, totalPeriods),
        color: _green,
        style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
      ),
    );
  }
}
