import 'package:intl/intl.dart';
import 'package:money_flow/features/reports/data/models/report_period.dart';
import 'package:money_flow/features/reports/data/models/reports_statistics.dart';
import 'package:money_flow/features/reports/data/reports_data_helper.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class ReportsStatisticsHelper {
  static ReportsStatistics build(
    List<TransactionModel> transactions,
    ReportPeriod period, {
    DateTime? now,
  }) {
    final today = ReportsDataHelper.dateOnly(now ?? DateTime.now());
    final start = ReportsDataHelper.periodStart(period, today);
    final totalDays = today.difference(start).inDays + 1;

    final current = _inRange(transactions, start, today);
    final previousRange = _previousRange(start, totalDays);
    final previous = _inRange(transactions, previousRange.$1, previousRange.$2);

    double totalIncome = 0;
    double totalExpense = 0;
    int expenseCount = 0;
    TransactionModel? largestExpense;
    final categoryTotals = <String, double>{};
    final dailyExpenseTotals = <DateTime, double>{};

    for (final tx in current) {
      if (!tx.isExpense) {
        totalIncome += tx.amount;
        continue;
      }
      totalExpense += tx.amount;
      expenseCount++;
      if (largestExpense == null || tx.amount > largestExpense.amount) {
        largestExpense = tx;
      }
      categoryTotals[tx.title] = (categoryTotals[tx.title] ?? 0) + tx.amount;
      final day = ReportsDataHelper.dateOnly(tx.date);
      dailyExpenseTotals[day] = (dailyExpenseTotals[day] ?? 0) + tx.amount;
    }

    final previousExpense = previous
        .where((tx) => tx.isExpense)
        .fold<double>(0, (sum, tx) => sum + tx.amount);

    final topCategory = _topEntry(categoryTotals);
    final peakDay = _topEntry(dailyExpenseTotals);

    return ReportsStatistics(
      totalIncome: totalIncome,
      totalExpense: totalExpense,
      netCashFlow: totalIncome - totalExpense,
      savingsRate: totalIncome > 0
          ? ((totalIncome - totalExpense) / totalIncome) * 100
          : null,
      averageDailySpend: totalExpense / totalDays,
      spendingChangePercent: previousExpense > 0
          ? ((totalExpense - previousExpense) / previousExpense) * 100
          : null,
      topCategoryName: topCategory?.key,
      topCategoryAmount: topCategory?.value ?? 0,
      peakDayLabel: peakDay == null
          ? null
          : DateFormat('EEE, d MMM').format(peakDay.key),
      peakDayAmount: peakDay?.value ?? 0,
      largestExpenseTitle: largestExpense?.title,
      largestExpenseAmount: largestExpense?.amount ?? 0,
      noSpendDays: (totalDays - dailyExpenseTotals.length).clamp(0, totalDays),
      totalDays: totalDays,
      expenseCount: expenseCount,
      averageExpense: expenseCount > 0 ? totalExpense / expenseCount : 0,
    );
  }

  static (DateTime, DateTime) _previousRange(DateTime start, int totalDays) {
    final prevEnd = start.subtract(const Duration(days: 1));
    final prevStart = prevEnd.subtract(Duration(days: totalDays - 1));
    return (prevStart, prevEnd);
  }

  static List<TransactionModel> _inRange(
    List<TransactionModel> transactions,
    DateTime start,
    DateTime end,
  ) {
    return transactions.where((tx) {
      final day = ReportsDataHelper.dateOnly(tx.date);
      return !day.isBefore(start) && !day.isAfter(end);
    }).toList();
  }

  static MapEntry<K, double>? _topEntry<K>(Map<K, double> totals) {
    if (totals.isEmpty) return null;
    return totals.entries.reduce((a, b) => a.value >= b.value ? a : b);
  }

  static String formatAmount(double value) => value == value.roundToDouble()
      ? value.toStringAsFixed(0)
      : value.toStringAsFixed(2);
}
