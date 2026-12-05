import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/utils/category_resolver.dart';
import 'package:money_flow/features/budget/data/models/budget_limit_item.dart';
import 'package:money_flow/features/budget/data/models/budget_model.dart';
import 'package:money_flow/features/budget/data/models/budget_period.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class BudgetDataHelper {
  static DateTime _dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static bool isInPeriod(
    DateTime date,
    BudgetPeriod period, {
    DateTime? nowOverride,
  }) {
    final now = nowOverride ?? DateTime.now();
    final today = _dateOnly(now);
    final normalizedDate = _dateOnly(date);

    switch (period) {
      case BudgetPeriod.weekly:
        final weekStart = today.subtract(Duration(days: today.weekday - 1));
        final weekEnd = weekStart.add(const Duration(days: 6));
        return !normalizedDate.isBefore(weekStart) &&
            !normalizedDate.isAfter(weekEnd);

      case BudgetPeriod.monthly:
        return date.year == now.year && date.month == now.month;
    }
  }

  static double spentForCategory(
    List<TransactionModel> transactions,
    String categoryTitle,
    BudgetPeriod period,
  ) {
    final now = DateTime.now();
    return transactions
        .where(
          (transaction) =>
              transaction.isExpense &&
              transaction.title == categoryTitle &&
              isInPeriod(transaction.date, period, nowOverride: now),
        )
        .fold<double>(0, (sum, transaction) => sum + transaction.amount);
  }

  static List<BudgetLimitItem> buildBudgetItems({
    required List<BudgetModel> budgets,
    required List<TransactionModel> transactions,
    required HiveService hiveService,
  }) {
    if (budgets.isEmpty) return const [];

    final now = DateTime.now();
    final today = _dateOnly(now);
    final weekStart = today.subtract(Duration(days: today.weekday - 1));
    final weekEnd = weekStart.add(const Duration(days: 6));

    final weeklySpent = <String, double>{};
    final monthlySpent = <String, double>{};

    for (final tx in transactions) {
      if (!tx.isExpense) continue;
      final d = _dateOnly(tx.date);
      if (!d.isBefore(weekStart) && !d.isAfter(weekEnd)) {
        weeklySpent[tx.title] = (weeklySpent[tx.title] ?? 0) + tx.amount;
      }
      if (tx.date.year == now.year && tx.date.month == now.month) {
        monthlySpent[tx.title] = (monthlySpent[tx.title] ?? 0) + tx.amount;
      }
    }

    final allCategories = <CategoryModel>[
      ...AppCategories.expenseCategories,
      ...AppCategories.incomeCategories,
      ...hiveService.getCategories(),
    ];

    return budgets.map((budget) {
      final category = CategoryResolver.findCategory(
        title: budget.categoryTitle,
        isExpense: true,
        allCategories: allCategories,
      );
      final spent = budget.period == BudgetPeriod.weekly
          ? (weeklySpent[budget.categoryTitle] ?? 0.0)
          : (monthlySpent[budget.categoryTitle] ?? 0.0);

      return BudgetLimitItem(
        budget: budget,
        title: budget.categoryTitle,
        icon: category.icon,
        iconColor: category.color,
        spent: spent,
        limit: budget.limitAmount,
        period: budget.period,
      );
    }).toList()..sort((a, b) => b.percentage.compareTo(a.percentage));
  }
}
