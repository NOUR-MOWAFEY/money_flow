import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/budget/data/budget_history_helper.dart';
import 'package:money_flow/features/budget/data/models/budget_history_summary.dart';
import 'package:money_flow/features/budget/data/models/budget_model.dart';
import 'package:money_flow/features/budget/data/models/budget_period.dart';
import 'package:money_flow/features/budget/data/models/budget_period_history.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

part 'budget_history_state.dart';

class BudgetHistoryCubit extends Cubit<BudgetHistoryState> {
  BudgetHistoryCubit(
    this.hiveService, {
    BudgetPeriod? initialPeriod,
    String? initialCategoryTitle,
    DateTime Function()? nowProvider,
  })  : _nowProvider = nowProvider ?? DateTime.now,
        super(BudgetHistoryInitial()) {
    _selectedPeriod = initialPeriod ?? _resolveDefaultPeriod();
    _selectedCategoryTitle = initialCategoryTitle;

    _transactionsSubscription = hiveService.watchTransactions().listen((_) {
      _reload();
    });
    _budgetsSubscription = hiveService.watchBudgets().listen((_) {
      _reload();
    });
    _categoriesSubscription = hiveService.watchCategories().listen((_) {
      _reload();
    });

    loadHistory();
  }

  final HiveService hiveService;
  final DateTime Function() _nowProvider;

  StreamSubscription? _transactionsSubscription;
  StreamSubscription? _budgetsSubscription;
  StreamSubscription? _categoriesSubscription;

  late BudgetPeriod _selectedPeriod;
  String? _selectedCategoryTitle;

  BudgetPeriod get selectedPeriod => _selectedPeriod;
  String? get selectedCategoryTitle => _selectedCategoryTitle;

  BudgetPeriod _resolveDefaultPeriod() {
    try {
      final budgets = hiveService.getBudgets();
      if (budgets.any((b) => b.period == BudgetPeriod.monthly)) {
        return BudgetPeriod.monthly;
      }
      if (budgets.any((b) => b.period == BudgetPeriod.weekly)) {
        return BudgetPeriod.weekly;
      }
    } catch (_) {
      // Fallback to monthly if budgets cannot be read during construction.
    }
    return BudgetPeriod.monthly;
  }

  void loadHistory() {
    emit(BudgetHistoryLoading());
    _reload();
  }

  void changePeriod(BudgetPeriod period) {
    if (_selectedPeriod == period) return;
    _selectedPeriod = period;
    _selectedCategoryTitle = null;
    emit(BudgetHistoryLoading());
    _reload();
  }

  void selectCategory(String? categoryTitle) {
    if (_selectedCategoryTitle == categoryTitle) return;
    _selectedCategoryTitle = categoryTitle;
    _reload();
  }

  String _readCurrency() {
    try {
      return hiveService.currentUser?.defaultCurrency ?? 'EGP';
    } catch (_) {
      return 'EGP';
    }
  }

  void _reload() {
    if (isClosed) return;
    try {
      final allBudgets = hiveService.getBudgets();
      final budgetsForPeriod = allBudgets
          .where((budget) => budget.period == _selectedPeriod)
          .toList()
        ..sort((a, b) => a.categoryTitle.compareTo(b.categoryTitle));

      if (_selectedCategoryTitle != null &&
          !budgetsForPeriod.any(
            (b) => b.categoryTitle == _selectedCategoryTitle,
          )) {
        _selectedCategoryTitle = null;
      }

      final transactions = hiveService.getTransactions();
      final periods = BudgetHistoryHelper.buildHistory(
        budgets: allBudgets,
        transactions: transactions,
        hiveService: hiveService,
        period: _selectedPeriod,
        categoryTitle: _selectedCategoryTitle,
        now: _nowProvider(),
      );

      final summary = BudgetHistoryHelper.buildSummary(periods);

      emit(
        BudgetHistorySuccess(
          selectedPeriod: _selectedPeriod,
          selectedCategoryTitle: _selectedCategoryTitle,
          budgetsForPeriod: budgetsForPeriod,
          periods: periods,
          summary: summary,
          transactions: transactions,
          currency: _readCurrency(),
          hasAnyBudgets: allBudgets.isNotEmpty,
        ),
      );
    } catch (_) {
      emit(BudgetHistoryFailure('Failed to load budget history. Please try again.'));
    }
  }

  @override
  Future<void> close() {
    _transactionsSubscription?.cancel();
    _budgetsSubscription?.cancel();
    _categoriesSubscription?.cancel();
    return super.close();
  }
}
