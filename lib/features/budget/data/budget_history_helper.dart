import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/utils/get_category.dart';
import 'package:money_flow/features/budget/data/budget_history_summary_helper.dart';
import 'package:money_flow/features/budget/data/budget_period_bounds_helper.dart';
import 'package:money_flow/features/budget/data/models/budget_history_summary.dart';
import 'package:money_flow/features/budget/data/models/budget_limit_item.dart';
import 'package:money_flow/features/budget/data/models/budget_model.dart';
import 'package:money_flow/features/budget/data/models/budget_period.dart';
import 'package:money_flow/features/budget/data/models/budget_period_history.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

/// Builds reverse-chronological budget history entries and period transaction lookups.
class BudgetHistoryHelper {
  static const int defaultMaxMonthlyPeriods = 12;
  static const int defaultMaxWeeklyPeriods = 16;

  static ({DateTime start, DateTime end}) periodBoundsForDate(
    DateTime date,
    BudgetPeriod period,
  ) =>
      BudgetPeriodBoundsHelper.periodBoundsForDate(date, period);

  static ({DateTime start, DateTime end}) previousPeriodBounds(
    DateTime currentStart,
    BudgetPeriod period,
  ) =>
      BudgetPeriodBoundsHelper.previousPeriodBounds(currentStart, period);

  static String formatPeriodLabel(
    DateTime start,
    DateTime end,
    BudgetPeriod period,
  ) =>
      BudgetPeriodBoundsHelper.formatPeriodLabel(start, end, period);

  static List<BudgetPeriodHistory> buildHistory({
    required List<BudgetModel> budgets,
    required List<TransactionModel> transactions,
    required HiveService hiveService,
    required BudgetPeriod period,
    String? categoryTitle,
    DateTime? now,
    int? maxPeriods,
  }) {
    final matchingBudgets = budgets.where((budget) {
      if (budget.period != period) return false;
      return categoryTitle == null || budget.categoryTitle == categoryTitle;
    }).toList();
    if (matchingBudgets.isEmpty) return const [];

    final referenceToday = BudgetPeriodBoundsHelper.dateOnly(now ?? DateTime.now());
    final currentBounds = BudgetPeriodBoundsHelper.periodBoundsForDate(
      referenceToday,
      period,
    );
    final limitCount = maxPeriods ??
        (period == BudgetPeriod.monthly
            ? defaultMaxMonthlyPeriods
            : defaultMaxWeeklyPeriods);

    final expenses = transactions.where((t) => t.isExpense).toList();
    final earliestWindowStart = _resolveEarliestWindowStart(
      expenses,
      currentBounds.end,
      currentBounds.start,
      period,
    );

    final periods = <BudgetPeriodHistory>[];
    var cursor = currentBounds;
    while (periods.length < limitCount &&
        !cursor.start.isBefore(earliestWindowStart)) {
      periods.add(
        _buildSinglePeriod(
          budgets: matchingBudgets,
          expenses: expenses,
          hiveService: hiveService,
          period: period,
          start: cursor.start,
          end: cursor.end,
          isCurrent: cursor.start == currentBounds.start,
        ),
      );
      cursor = BudgetPeriodBoundsHelper.previousPeriodBounds(cursor.start, period);
    }
    return periods;
  }

  static DateTime _resolveEarliestWindowStart(
    List<TransactionModel> expenses,
    DateTime currentEnd,
    DateTime currentStart,
    BudgetPeriod period,
  ) {
    DateTime? earliest;
    for (final tx in expenses) {
      final date = BudgetPeriodBoundsHelper.dateOnly(tx.date);
      if (date.isAfter(currentEnd)) continue;
      if (earliest == null || date.isBefore(earliest)) earliest = date;
    }
    if (earliest == null) return currentStart;
    return BudgetPeriodBoundsHelper.periodBoundsForDate(earliest, period).start;
  }

  static BudgetPeriodHistory _buildSinglePeriod({
    required List<BudgetModel> budgets,
    required List<TransactionModel> expenses,
    required HiveService hiveService,
    required BudgetPeriod period,
    required DateTime start,
    required DateTime end,
    required bool isCurrent,
  }) {
    final spentByCategory = <String, double>{};
    for (final tx in expenses) {
      final date = BudgetPeriodBoundsHelper.dateOnly(tx.date);
      if (!date.isBefore(start) && !date.isAfter(end)) {
        spentByCategory[tx.title] = (spentByCategory[tx.title] ?? 0) + tx.amount;
      }
    }

    final items = budgets.map((budget) {
      final category = getCategory(budget.categoryTitle, true, hiveService);
      return BudgetLimitItem(
        budget: budget,
        title: budget.categoryTitle,
        icon: category.icon,
        iconColor: category.color,
        spent: spentByCategory[budget.categoryTitle] ?? 0.0,
        limit: budget.limitAmount,
        period: budget.period,
      );
    }).toList()
      ..sort((a, b) {
        final cmp = b.percentage.compareTo(a.percentage);
        return cmp != 0 ? cmp : b.spent.compareTo(a.spent);
      });

    return BudgetPeriodHistory(
      periodType: period,
      startDate: start,
      endDate: end,
      label: BudgetPeriodBoundsHelper.formatPeriodLabel(start, end, period),
      shortLabel: BudgetPeriodBoundsHelper.formatShortLabel(start, period),
      isCurrent: isCurrent,
      items: items,
    );
  }

  static List<TransactionModel> transactionsForCategoryInPeriod({
    required List<TransactionModel> transactions,
    required String categoryTitle,
    required DateTime startDate,
    required DateTime endDate,
  }) {
    final start = BudgetPeriodBoundsHelper.dateOnly(startDate);
    final end = BudgetPeriodBoundsHelper.dateOnly(endDate);
    return transactions.where((tx) {
      if (!tx.isExpense || tx.title != categoryTitle) return false;
      final date = BudgetPeriodBoundsHelper.dateOnly(tx.date);
      return !date.isBefore(start) && !date.isAfter(end);
    }).toList()
      ..sort((a, b) => b.date.compareTo(a.date));
  }

  static BudgetHistorySummary buildSummary(List<BudgetPeriodHistory> periods) =>
      BudgetHistorySummaryHelper.build(periods);
}
