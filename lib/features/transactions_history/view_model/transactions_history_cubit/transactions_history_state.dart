part of 'transactions_history_cubit.dart';

@immutable
abstract class TransactionsHistoryState {}

class TransactionsHistoryInitial extends TransactionsHistoryState {}

class TransactionsHistoryLoading extends TransactionsHistoryState {}

sealed class TransactionsHistoryListItem {
  const TransactionsHistoryListItem();
}

class TransactionsHistoryDateHeaderItem extends TransactionsHistoryListItem {
  const TransactionsHistoryDateHeaderItem({
    required this.date,
    required this.dayTotal,
  });

  final DateTime date;
  final double dayTotal;
}

class TransactionsHistoryTransactionItem extends TransactionsHistoryListItem {
  const TransactionsHistoryTransactionItem({required this.transaction});

  final TransactionModel transaction;
}

class TransactionsHistorySuccess extends TransactionsHistoryState {
  factory TransactionsHistorySuccess({
    required List<TransactionModel> allTransactions,
    required List<TransactionModel> filteredTransactions,
    required List<CategoryModel> allCategories,
    required TransactionHistoryFilter filter,
  }) {
    var income = 0.0;
    var expense = 0.0;
    for (final t in filteredTransactions) {
      if (t.isExpense) {
        expense += t.amount;
      } else {
        income += t.amount;
      }
    }
    return TransactionsHistorySuccess._(
      allTransactions: allTransactions,
      filteredTransactions: filteredTransactions,
      allCategories: allCategories,
      filter: filter,
      totalIncome: income,
      totalExpense: expense,
      netBalance: income - expense,
    );
  }

  TransactionsHistorySuccess._({
    required this.allTransactions,
    required this.filteredTransactions,
    required this.allCategories,
    required this.filter,
    required this.totalIncome,
    required this.totalExpense,
    required this.netBalance,
  });

  final List<TransactionModel> allTransactions;
  final List<TransactionModel> filteredTransactions;
  final List<CategoryModel> allCategories;
  final TransactionHistoryFilter filter;

  final double totalIncome;
  final double totalExpense;
  final double netBalance;

  final Map<String, CategoryModel> _categoryCache = {};
  late final List<EnvironmentModel>? _cachedEnvironments =
      Hive.isBoxOpen(EnvironmentStorageService.boxName)
          ? Hive.box<EnvironmentModel>(
              EnvironmentStorageService.boxName,
            ).values.toList()
          : null;
  late final Set<String> _activeEnvironmentIds =
      (_cachedEnvironments ?? const []).map((e) => e.id).toSet();
  late final Set<String> _activeEnvironmentNames =
      (_cachedEnvironments ?? const [])
          .map((e) => e.name.trim().toLowerCase())
          .toSet();

  bool get isEmpty => filteredTransactions.isEmpty;
  bool get hasTransactionsInDb => allTransactions.isNotEmpty;

  /// Checks whether [transaction] is linked to an active environment using a
  /// cached lookup table when the Hive environments box is open.
  bool isTransactionEnvironmentActive(TransactionModel transaction) {
    if (!transaction.isEnvironmentLinked) return false;
    final envs = _cachedEnvironments;
    if (envs == null) {
      return transaction.isEnvironmentActive();
    }
    final envId = transaction.environmentId;
    if (envId != null && envId.isNotEmpty) {
      return _activeEnvironmentIds.contains(envId);
    }
    final envName = transaction.extractedEnvironmentName;
    if (envName != null && envName.isNotEmpty) {
      return _activeEnvironmentNames.contains(envName.trim().toLowerCase());
    }
    return false;
  }

  /// Finds the matching category for a transaction by title and type.
  CategoryModel findCategory(String title, bool isExpense) {
    final cacheKey = '${isExpense ? 1 : 0}_$title';
    final cached = _categoryCache[cacheKey];
    if (cached != null) return cached;

    final resolved = CategoryResolver.findCategory(
      title: title,
      isExpense: isExpense,
      allCategories: allCategories,
      environments: _cachedEnvironments,
    );
    _categoryCache[cacheKey] = resolved;
    return resolved;
  }

  /// Groups filtered transactions by normalized calendar date (year, month, day).
  late final Map<DateTime, List<TransactionModel>> groupedByDate =
      _buildGroupedByDate();

  Map<DateTime, List<TransactionModel>> _buildGroupedByDate() {
    final Map<DateTime, List<TransactionModel>> groups = {};
    for (final transaction in filteredTransactions) {
      final dateKey = DateTime(
        transaction.date.year,
        transaction.date.month,
        transaction.date.day,
      );
      groups.putIfAbsent(dateKey, () => []).add(transaction);
    }
    return groups;
  }

  /// Flattens grouped transactions into date headers and transaction items for
  /// O(1) indexed access in a lazy [SliverList.builder].
  late final List<TransactionsHistoryListItem> flattenedItems =
      _buildFlattenedItems();

  List<TransactionsHistoryListItem> _buildFlattenedItems() {
    final items = <TransactionsHistoryListItem>[];
    for (final entry in groupedByDate.entries) {
      var dayTotal = 0.0;
      for (final t in entry.value) {
        dayTotal += t.isExpense ? -t.amount : t.amount;
      }
      items.add(
        TransactionsHistoryDateHeaderItem(
          date: entry.key,
          dayTotal: dayTotal,
        ),
      );
      for (final t in entry.value) {
        items.add(TransactionsHistoryTransactionItem(transaction: t));
      }
    }
    return items;
  }
}

class TransactionsHistoryFailure extends TransactionsHistoryState {
  TransactionsHistoryFailure(this.message);
  final String message;
}
