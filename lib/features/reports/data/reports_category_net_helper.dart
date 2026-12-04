import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/utils/category_resolver.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/reports/data/models/category_net_item.dart';
import 'package:money_flow/features/reports/data/models/report_period.dart';
import 'package:money_flow/features/reports/data/reports_data_helper.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class ReportsCategoryNetHelper {
  static List<CategoryNetItem> build(
    List<TransactionModel> transactions,
    ReportPeriod period, {
    List<CategoryModel> customCategories = const [],
    List<EnvironmentModel> environments = const [],
    DateTime? now,
  }) {
    final filtered = ReportsDataHelper.filterByPeriod(
      transactions,
      period,
      now: now,
    );

    if (filtered.isEmpty) return const [];

    final allCategories = [
      ...AppCategories.expenseCategories,
      ...AppCategories.incomeCategories,
      ...customCategories,
    ];

    final grouped = <String, _CategoryAccumulator>{};
    for (final tx in filtered) {
      final key = tx.title.trim().toLowerCase();
      final acc = grouped.putIfAbsent(key, () => _CategoryAccumulator(tx.title));
      acc.count++;
      if (tx.isExpense) {
        acc.expense += tx.amount;
      } else {
        acc.income += tx.amount;
      }
    }

    final items = grouped.values.map((acc) {
      final net = acc.income - acc.expense;
      final isExpenseDominant = acc.expense >= acc.income;
      final resolved = CategoryResolver.findCategory(
        title: acc.title,
        isExpense: isExpenseDominant,
        allCategories: allCategories,
        environments: environments,
      );

      return CategoryNetItem(
        title: acc.title,
        totalIncome: acc.income,
        totalExpense: acc.expense,
        netAmount: net,
        transactionCount: acc.count,
        icon: resolved.icon,
        color: resolved.color,
      );
    }).toList();

    items.sort((a, b) {
      final netCmp = b.netAmount.abs().compareTo(a.netAmount.abs());
      if (netCmp != 0) return netCmp;
      final countCmp = b.transactionCount.compareTo(a.transactionCount);
      if (countCmp != 0) return countCmp;
      return a.title.compareTo(b.title);
    });

    return items;
  }

  static List<CategoryNetItem> filterItems(
    List<CategoryNetItem> items,
    CategoryNetFilter filter,
  ) {
    switch (filter) {
      case CategoryNetFilter.all:
        return items;
      case CategoryNetFilter.income:
        return items.where((item) => item.netAmount > 0).toList();
      case CategoryNetFilter.expense:
        return items.where((item) => item.netAmount < 0).toList();
    }
  }

  static double sumNetIncome(List<CategoryNetItem> items) => items
      .where((item) => item.netAmount > 0)
      .fold<double>(0, (sum, item) => sum + item.netAmount);

  static double sumNetExpense(List<CategoryNetItem> items) => items
      .where((item) => item.netAmount < 0)
      .fold<double>(0, (sum, item) => sum + item.netAmount.abs());
}

class _CategoryAccumulator {
  _CategoryAccumulator(this.title);

  final String title;
  double income = 0;
  double expense = 0;
  int count = 0;
}
