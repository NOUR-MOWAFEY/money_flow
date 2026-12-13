import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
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
  List<CategoryNetItem>? _cachedAllItems;
  double _cachedTotalNetIncome = 0;
  double _cachedTotalNetExpense = 0;
  String _cachedCurrency = 'EGP';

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
    final cached = _cachedAllItems;
    if (cached == null) {
      _reload();
      return;
    }
    _emitFiltered(cached);
  }

  void _reload() {
    if (isClosed) return;
    try {
      final allItems = ReportsCategoryNetHelper.build(
        hiveService.getTransactionsUnsorted(),
        _selectedPeriod,
        customCategories: hiveService.getCategories(),
        environments: hiveService.getEnvironmentsUnsorted(),
      );
      _cachedAllItems = allItems;
      _cachedTotalNetIncome = ReportsCategoryNetHelper.sumNetIncome(allItems);
      _cachedTotalNetExpense = ReportsCategoryNetHelper.sumNetExpense(allItems);
      _cachedCurrency =
          hiveService.userStorage.currentUser?.defaultCurrency ?? 'EGP';

      _emitFiltered(allItems);
    } catch (_) {
      if (!isClosed) {
        emit(CategoryNetsFailure(currentAppLocalizations().reportsCategoryNetsLoadError));
      }
    }
  }

  void _emitFiltered(List<CategoryNetItem> allItems) {
    if (isClosed) return;
    final filteredItems = ReportsCategoryNetHelper.filterItems(
      allItems,
      _filter,
    );
    emit(
      CategoryNetsSuccess(
        selectedPeriod: _selectedPeriod,
        filter: _filter,
        items: filteredItems,
        totalNetIncome: _cachedTotalNetIncome,
        totalNetExpense: _cachedTotalNetExpense,
        currency: _cachedCurrency,
      ),
    );
  }

  @override
  Future<void> close() {
    _transactionsSubscription?.cancel();
    _userSubscription?.cancel();
    return super.close();
  }
}
