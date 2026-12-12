import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/pinned_category_ref.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

/// Pure logic helper for resolving pinned and most-used categories.
class PinnedCategoriesResolver {
  const PinnedCategoriesResolver._();

  static const int maxQuickCategories = 4;

  /// Collects all built-in and custom categories from storage.
  static List<CategoryModel> getAllCategories(HiveService hiveService) {
    return [
      ...AppCategories.expenseCategories,
      ...AppCategories.incomeCategories,
      ...hiveService.getCategories(),
    ];
  }

  /// Resolves stored [refs] against [allCategories], preserving order up to [maxQuickCategories].
  static List<CategoryModel> resolvePinnedCategories({
    required List<PinnedCategoryRef> refs,
    required List<CategoryModel> allCategories,
  }) {
    final resolved = <CategoryModel>[];
    for (final ref in refs) {
      final match = findMatch(
        title: ref.title,
        type: ref.categoryType,
        allCategories: allCategories,
      );
      if (match != null && !_containsCategory(resolved, match)) {
        resolved.add(match);
      }
      if (resolved.length >= maxQuickCategories) break;
    }
    return resolved;
  }

  /// Computes up to [limit] most frequently used categories from [transactions].
  static List<CategoryModel> computeMostUsedCategories({
    required List<TransactionModel> transactions,
    required List<CategoryModel> allCategories,
    int limit = maxQuickCategories,
  }) {
    final stats = <PinnedCategoryRef, _CategoryUsage>{};

    for (final transaction in transactions) {
      if (transaction.isEnvironmentLinked) continue;
      if (transaction.title == AppCategories.deletedCategory.title) continue;

      final type = transaction.isExpense
          ? CategoryType.expenses
          : CategoryType.income;
      final category = findMatch(
        title: transaction.title,
        type: type,
        allCategories: allCategories,
      );
      if (category == null) continue;

      final ref = PinnedCategoryRef.fromCategory(category);
      final current = stats[ref];
      if (current == null) {
        stats[ref] = _CategoryUsage(
          category: category,
          count: 1,
          lastUsed: transaction.date,
        );
      } else {
        current.count += 1;
        if (transaction.date.isAfter(current.lastUsed)) {
          current.lastUsed = transaction.date;
        }
      }
    }

    final sorted = stats.values.toList()
      ..sort((a, b) {
        final countCmp = b.count.compareTo(a.count);
        if (countCmp != 0) return countCmp;
        return b.lastUsed.compareTo(a.lastUsed);
      });

    return sorted.take(limit).map((usage) => usage.category).toList();
  }

  /// Finds a category in [allCategories] matching [title] (case-insensitive) and [type].
  static CategoryModel? findMatch({
    required String title,
    required CategoryType type,
    required List<CategoryModel> allCategories,
  }) {
    final targetTitle = title.trim().toLowerCase();
    for (final category in allCategories) {
      if (category.categoryType == type &&
          category.title.trim().toLowerCase() == targetTitle) {
        return category;
      }
    }
    return null;
  }

  static bool _containsCategory(
    List<CategoryModel> list,
    CategoryModel target,
  ) {
    final targetRef = PinnedCategoryRef.fromCategory(target);
    return list.any((item) => PinnedCategoryRef.fromCategory(item) == targetRef);
  }
}

class _CategoryUsage {
  _CategoryUsage({
    required this.category,
    required this.count,
    required this.lastUsed,
  });

  final CategoryModel category;
  int count;
  DateTime lastUsed;
}
