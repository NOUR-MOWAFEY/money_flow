part of 'budget_history_cubit.dart';

@immutable
abstract class BudgetHistoryState {}

class BudgetHistoryInitial extends BudgetHistoryState {}

class BudgetHistoryLoading extends BudgetHistoryState {}

class BudgetHistorySuccess extends BudgetHistoryState {
  BudgetHistorySuccess({
    required this.selectedPeriod,
    required this.selectedCategoryTitle,
    required this.budgetsForPeriod,
    required this.periods,
    required this.summary,
    required this.transactions,
    required this.currency,
    required this.hasAnyBudgets,
  });

  final BudgetPeriod selectedPeriod;
  final String? selectedCategoryTitle;
  final List<BudgetModel> budgetsForPeriod;
  final List<BudgetPeriodHistory> periods;
  final BudgetHistorySummary summary;
  final List<TransactionModel> transactions;
  final String currency;
  final bool hasAnyBudgets;

  bool get hasBudgetsForPeriod => budgetsForPeriod.isNotEmpty;
}

class BudgetHistoryFailure extends BudgetHistoryState {
  BudgetHistoryFailure(this.message);

  final String message;
}
