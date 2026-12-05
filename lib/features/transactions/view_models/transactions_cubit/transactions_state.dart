part of 'transactions_cubit.dart';

@immutable
abstract class TransactionsState {}

class TransactionsInitial extends TransactionsState {}

class TransactionsLoading extends TransactionsState {}

class TransactionsSuccess extends TransactionsState {
  final List<TransactionModel> transactions;
  final List<CategoryModel> allCategories;
  final List<EnvironmentModel>? _environments;
  final double balance;
  final double totalIncome;
  final double totalExpense;
  final Set<String> _activeEnvIds;
  final Set<String> _activeEnvNames;

  TransactionsSuccess(
    this.transactions,
    this.allCategories, {
    List<EnvironmentModel>? environments,
  }) : _environments = environments,
       balance = _computeBalance(transactions),
       totalIncome = _computeIncome(transactions),
       totalExpense = _computeExpense(transactions),
       _activeEnvIds = environments == null
           ? const {}
           : {for (final env in environments) env.id},
       _activeEnvNames = environments == null
           ? const {}
           : {for (final env in environments) env.name.trim().toLowerCase()};

  static double _computeBalance(List<TransactionModel> transactions) {
    double sum = 0;
    for (final transaction in transactions) {
      sum += transaction.isExpense ? -transaction.amount : transaction.amount;
    }
    return sum;
  }

  static double _computeIncome(List<TransactionModel> transactions) {
    double sum = 0;
    for (final transaction in transactions) {
      if (!transaction.isExpense) sum += transaction.amount;
    }
    return sum;
  }

  static double _computeExpense(List<TransactionModel> transactions) {
    double sum = 0;
    for (final transaction in transactions) {
      if (transaction.isExpense) sum += transaction.amount;
    }
    return sum;
  }

  /// Checks whether a transaction is linked to an existing environment using the cached list.
  bool isTransactionEnvironmentActive(TransactionModel transaction) {
    if (!transaction.isEnvironmentLinked) return false;
    if (_environments == null) {
      return transaction.isEnvironmentActive();
    }
    final envId = transaction.environmentId;
    if (envId != null && envId.isNotEmpty) {
      return _activeEnvIds.contains(envId);
    }
    final envName = transaction.extractedEnvironmentName;
    if (envName != null && envName.isNotEmpty) {
      return _activeEnvNames.contains(envName.trim().toLowerCase());
    }
    return false;
  }

  /// Finds the matching category for a transaction by title and type.
  CategoryModel findCategory(String title, bool isExpense) {
    return CategoryResolver.findCategory(
      title: title,
      isExpense: isExpense,
      allCategories: allCategories,
      environments: _environments,
    );
  }
}

class TransactionsFailure extends TransactionsState {
  final String message;
  TransactionsFailure(this.message);
}
