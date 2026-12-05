import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/utils/category_resolver.dart';
import 'package:money_flow/features/budget/data/budget_history_summary_helper.dart';
import 'package:money_flow/features/budget/data/budget_period_bounds_helper.dart';
import 'package:money_flow/features/budget/data/models/budget_history_summary.dart';
import 'package:money_flow/features/budget/data/models/budget_limit_item.dart';
import 'package:money_flow/features/budget/data/models/budget_model.dart';
import 'package:money_flow/features/budget/data/models/budget_period.dart';
import 'package:money_flow/features/budget/data/models/budget_period_history.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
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

    DateTime? earliest;
    final expenses = <({TransactionModel tx, DateTime date})>[];
    for (final tx in transactions) {
      if (!tx.isExpense) continue;
      final date = BudgetPeriodBoundsHelper.dateOnly(tx.date);
      expenses.add((tx: tx, date: date));
      if (!date.isAfter(currentBounds.end)) {
        if (earliest == null || date.isBefore(earliest)) earliest = date;
      }
    }

    final earliestWindowStart = earliest == null
        ? currentBounds.start
        : BudgetPeriodBoundsHelper.periodBoundsForDate(earliest, period).start;

    final windows = <({DateTime start, DateTime end, bool isCurrent})>[];
    var cursor = currentBounds;
    while (windows.length < limitCount &&
        !cursor.start.isBefore(earliestWindowStart)) {
      windows.add((
        start: cursor.start,
        end: cursor.end,
        isCurrent: cursor.start == currentBounds.start,
      ));
      cursor = BudgetPeriodBoundsHelper.previousPeriodBounds(cursor.start, period);
    }

    // Single-pass bucketing of expenses into period windows.
    final spentBuckets = List<Map<String, double>>.generate(
      windows.length,
      (_) => <String, double>{},
    );
    if (windows.isNotEmpty) {
      final oldestStart = windows.last.start;
      final newestEnd = windows.first.end;
      for (final item in expenses) {
        final date = item.date;
        if (date.isBefore(oldestStart) || date.isAfter(newestEnd)) continue;
        for (var i = 0; i < windows.length; i++) {
          final w = windows[i];
          if (!date.isBefore(w.start) && !date.isAfter(w.end)) {
            spentBuckets[i][item.tx.title] =
                (spentBuckets[i][item.tx.title] ?? 0) + item.tx.amount;
            break;
          }
        }
      }
    }

    // Resolve category metadata once for all matching budgets.
    final allCategories = <CategoryModel>[
      ...AppCategories.expenseCategories,
      ...AppCategories.incomeCategories,
      ...hiveService.getCategories(),
    ];
    final resolvedCategories = <String, CategoryModel>{
      for (final budget in matchingBudgets)
        budget.categoryTitle: CategoryResolver.findCategory(
          title: budget.categoryTitle,
          isExpense: true,
          allCategories: allCategories,
        ),
    };

    final periods = <BudgetPeriodHistory>[];
    for (var i = 0; i < windows.length; i++) {
      final w = windows[i];
      periods.add(
        _buildSinglePeriod(
          budgets: matchingBudgets,
          spentByCategory: spentBuckets[i],
          resolvedCategories: resolvedCategories,
          period: period,
          start: w.start,
          end: w.end,
          isCurrent: w.isCurrent,
        ),
      );
    }
    return periods;
  }

  static BudgetPeriodHistory _buildSinglePeriod({
    required List<BudgetModel> budgets,
    required Map<String, double> spentByCategory,
    required Map<String, CategoryModel> resolvedCategories,
    required BudgetPeriod period,
    required DateTime start,
    required DateTime end,
    required bool isCurrent,
  }) {
    final items = budgets.map((budget) {
      final category = resolvedCategories[budget.categoryTitle] ??
          AppCategories.defaultCategory;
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
