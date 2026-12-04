class ReportsStatistics {
  const ReportsStatistics({
    required this.totalIncome,
    required this.totalExpense,
    required this.netCashFlow,
    required this.savingsRate,
    required this.averageDailySpend,
    required this.spendingChangePercent,
    required this.topCategoryName,
    required this.topCategoryAmount,
    required this.peakDayLabel,
    required this.peakDayAmount,
    required this.largestExpenseTitle,
    required this.largestExpenseAmount,
    required this.noSpendDays,
    required this.totalDays,
    required this.expenseCount,
    required this.averageExpense,
  });

  final double totalIncome;
  final double totalExpense;
  final double netCashFlow;
  final double? savingsRate;
  final double averageDailySpend;
  final double? spendingChangePercent;
  final String? topCategoryName;
  final double topCategoryAmount;
  final String? peakDayLabel;
  final double peakDayAmount;
  final String? largestExpenseTitle;
  final double largestExpenseAmount;
  final int noSpendDays;
  final int totalDays;
  final int expenseCount;
  final double averageExpense;
}
