/// Aggregated statistics across a list of [BudgetPeriodHistory] entries.
class BudgetHistorySummary {
  const BudgetHistorySummary({
    required this.totalPeriods,
    required this.onTrackPeriods,
    required this.overBudgetPeriods,
    required this.averageSpent,
    required this.averageLimit,
    required this.totalNetSaved,
  });

  static const empty = BudgetHistorySummary(
    totalPeriods: 0,
    onTrackPeriods: 0,
    overBudgetPeriods: 0,
    averageSpent: 0,
    averageLimit: 0,
    totalNetSaved: 0,
  );

  final int totalPeriods;
  final int onTrackPeriods;
  final int overBudgetPeriods;
  final double averageSpent;
  final double averageLimit;
  final double totalNetSaved;

  double get averageRatio =>
      averageLimit > 0 ? (averageSpent / averageLimit) : 0.0;

  int get averagePercentage => (averageRatio * 100).toInt();
}
