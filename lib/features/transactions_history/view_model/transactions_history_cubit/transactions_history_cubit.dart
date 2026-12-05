import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/utils/category_resolver.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';
import 'package:money_flow/features/transactions_history/data/models/transaction_date_filter.dart';
import 'package:money_flow/features/transactions_history/data/models/transaction_history_filter.dart';
import 'package:money_flow/features/transactions_history/data/models/transaction_sort_option.dart';
import 'package:money_flow/features/transactions_history/data/models/transaction_type_filter.dart';

part 'transactions_history_state.dart';

class TransactionsHistoryCubit extends Cubit<TransactionsHistoryState> {
  TransactionsHistoryCubit(this.hiveService)
    : super(TransactionsHistoryInitial()) {
    _categoriesSubscription = hiveService.watchCategories().listen((_) {
      _reload();
    });
    _transactionsSubscription = hiveService.watchTransactions().listen((_) {
      _reload();
    });
    _environmentsSubscription = hiveService.watchEnvironments().listen((_) {
      _reload();
    });
  }

  final HiveService hiveService;
  StreamSubscription? _categoriesSubscription;
  StreamSubscription? _transactionsSubscription;
  StreamSubscription? _environmentsSubscription;
  TransactionHistoryFilter _filter = TransactionHistoryFilter.initial;
  List<TransactionModel>? _cachedTransactions;
  List<CategoryModel>? _cachedCategories;

  TransactionHistoryFilter get currentFilter => _filter;

  void loadTransactions() {
    emit(TransactionsHistoryLoading());
    _reload();
  }

  void updateSearchQuery(String query) {
    _filter = _filter.copyWith(searchQuery: query);
    _applyFilterAndEmit();
  }

  void updateTypeFilter(TransactionTypeFilter type) {
    _filter = _filter.copyWith(typeFilter: type);
    _applyFilterAndEmit();
  }

  void updateDateFilter(
    TransactionDateFilter dateFilter, [
    DateTimeRange? customRange,
  ]) {
    _filter = _filter.copyWith(
      dateFilter: dateFilter,
      customDateRange: customRange,
      clearCustomDateRange: customRange == null,
    );
    _applyFilterAndEmit();
  }

  void updateCategoryFilter(String? categoryTitle) {
    _filter = _filter.copyWith(
      categoryFilter: categoryTitle,
      clearCategoryFilter: categoryTitle == null,
    );
    _applyFilterAndEmit();
  }

  void updateSortOption(TransactionSortOption sortOption) {
    _filter = _filter.copyWith(sortOption: sortOption);
    _applyFilterAndEmit();
  }

  void resetFilters() {
    _filter = TransactionHistoryFilter.initial;
    _applyFilterAndEmit();
  }

  Future<void> deleteTransaction(TransactionModel transaction) async {
    if (hiveService.isTransactionEnvironmentActive(transaction)) {
      emit(
        TransactionsHistoryFailure(
          'Environment transactions cannot be deleted directly. Settle or manage the environment instead.',
        ),
      );
      return;
    }
    try {
      await hiveService.deleteTransaction(transaction);
      if (isClosed) return;
      _reload();
    } catch (_) {
      if (!isClosed) {
        emit(
          TransactionsHistoryFailure(
            'Failed to delete transaction. Please try again.',
          ),
        );
      }
    }
  }

  void _reload() {
    if (isClosed) return;
    try {
      _cachedTransactions = hiveService.getTransactions();
      _cachedCategories = _buildAllCategories();
      _applyFilterAndEmit();
    } catch (_) {
      emit(
        TransactionsHistoryFailure(
          'Failed to load transactions history. Please try again.',
        ),
      );
    }
  }

  void _applyFilterAndEmit() {
    if (isClosed) return;
    final allTransactions = _cachedTransactions;
    final allCategories = _cachedCategories;
    if (allTransactions == null || allCategories == null) {
      _reload();
      return;
    }
    try {
      final normalizedQuery = _filter.searchQuery.trim().toLowerCase();
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final List<TransactionModel> filtered = _filter.isFiltered
          ? allTransactions
                .where(
                  (tx) => _filter.matches(
                    tx,
                    normalizedQuery: normalizedQuery,
                    todayOverride: today,
                  ),
                )
                .toList()
          : List<TransactionModel>.of(allTransactions);

      if (!_isSorted(filtered, _filter.sortOption)) {
        filtered.sort((a, b) => _filter.sortOption.compare(a, b));
      }

      emit(
        TransactionsHistorySuccess(
          allTransactions: allTransactions,
          filteredTransactions: filtered,
          allCategories: allCategories,
          filter: _filter,
        ),
      );
    } catch (_) {
      emit(
        TransactionsHistoryFailure(
          'Failed to load transactions history. Please try again.',
        ),
      );
    }
  }

  bool _isSorted(List<TransactionModel> list, TransactionSortOption option) {
    for (var i = 1; i < list.length; i++) {
      if (option.compare(list[i - 1], list[i]) > 0) {
        return false;
      }
    }
    return true;
  }

  List<CategoryModel> _buildAllCategories() {
    final userCategories = hiveService.getCategories();
    return [
      ...AppCategories.expenseCategories,
      ...AppCategories.incomeCategories,
      ...userCategories,
    ];
  }

  @override
  Future<void> close() {
    _categoriesSubscription?.cancel();
    _transactionsSubscription?.cancel();
    _environmentsSubscription?.cancel();
    return super.close();
  }
}
