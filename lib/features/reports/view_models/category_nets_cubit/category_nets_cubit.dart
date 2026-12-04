import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/reports/data/models/category_net_item.dart';
import 'package:money_flow/features/reports/data/models/report_period.dart';
import 'package:money_flow/features/reports/data/reports_category_net_helper.dart';

part 'category_nets_state.dart';

class CategoryNetsCubit extends Cubit<CategoryNetsState> {
  CategoryNetsCubit(
    this.hiveService, {
    ReportPeriod initialPeriod = ReportPeriod.weekly,
  }) : _selectedPeriod = initialPeriod,
       super(CategoryNetsLoading()) {
    _transactionsSubscription = hiveService.watchTransactions().listen((_) {
      _reload();
    });
    _userSubscription = hiveService.userStorage.watchUserModel().listen((_) {
      _reload();
    });
    _reload();
  }

  final HiveService hiveService;
  StreamSubscription? _transactionsSubscription;
  StreamSubscription? _userSubscription;
  ReportPeriod _selectedPeriod;
  CategoryNetFilter _filter = CategoryNetFilter.all;

  ReportPeriod get selectedPeriod => _selectedPeriod;
  CategoryNetFilter get filter => _filter;

  void changePeriod(ReportPeriod period) {
    if (_selectedPeriod == period) return;
    _selectedPeriod = period;
    emit(CategoryNetsLoading());
    _reload();
  }

  void changeFilter(CategoryNetFilter filter) {
    if (_filter == filter) return;
    _filter = filter;
    _reload();
  }

  void _reload() {
    try {
      final allItems = ReportsCategoryNetHelper.build(
        hiveService.getTransactions(),
        _selectedPeriod,
        customCategories: hiveService.getCategories(),
        environments: hiveService.getEnvironments(),
      );
      final filteredItems = ReportsCategoryNetHelper.filterItems(
        allItems,
        _filter,
      );
      final currency =
          hiveService.userStorage.currentUser?.defaultCurrency ?? 'EGP';

      emit(
        CategoryNetsSuccess(
          selectedPeriod: _selectedPeriod,
          filter: _filter,
          items: filteredItems,
          totalNetIncome: ReportsCategoryNetHelper.sumNetIncome(allItems),
          totalNetExpense: ReportsCategoryNetHelper.sumNetExpense(allItems),
          currency: currency,
        ),
      );
    } catch (_) {
      emit(CategoryNetsFailure('Failed to load category nets'));
    }
  }

  @override
  Future<void> close() {
    _transactionsSubscription?.cancel();
    _userSubscription?.cancel();
    return super.close();
  }
}
