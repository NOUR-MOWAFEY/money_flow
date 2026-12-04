import 'package:money_flow/features/budget/data/models/budget_history_summary.dart';
import 'package:money_flow/features/budget/data/models/budget_period_history.dart';

/// Aggregates summary metrics across a list of [BudgetPeriodHistory] periods.
class BudgetHistorySummaryHelper {
  static BudgetHistorySummary build(List<BudgetPeriodHistory> periods) {
    if (periods.isEmpty) {
      return BudgetHistorySummary.empty;
    }

    var onTrack = 0;
    var overBudget = 0;
    var totalSpent = 0.0;
    var totalLimit = 0.0;
    var netSaved = 0.0;

    for (final period in periods) {
      if (period.isOverBudget) {
        overBudget++;
      } else {
        onTrack++;
      }
      totalSpent += period.totalSpent;
      totalLimit += period.totalLimit;
      netSaved += period.remainingAmount;
    }

    return BudgetHistorySummary(
      totalPeriods: periods.length,
      onTrackPeriods: onTrack,
      overBudgetPeriods: overBudget,
      averageSpent: totalSpent / periods.length,
      averageLimit: totalLimit / periods.length,
      totalNetSaved: netSaved,
    );
  }
}
