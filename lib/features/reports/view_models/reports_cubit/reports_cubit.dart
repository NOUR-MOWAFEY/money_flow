import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/reports/data/models/category_net_item.dart';
import 'package:money_flow/features/reports/data/models/income_expense_bar_data.dart';
import 'package:money_flow/features/reports/data/models/pie_chart_item.dart';
import 'package:money_flow/features/reports/data/models/report_period.dart';
import 'package:money_flow/features/reports/data/models/reports_statistics.dart';
import 'package:money_flow/features/reports/data/reports_category_net_helper.dart';
import 'package:money_flow/features/reports/data/reports_data_helper.dart';
import 'package:money_flow/features/reports/data/reports_statistics_helper.dart';

part 'reports_state.dart';

class ReportsCubit extends Cubit<ReportsState> {
  ReportsCubit(this.hiveService) : super(ReportsInitial()) {
    _transactionsSubscription = hiveService.watchTransactions().listen((_) {
      _reload();
    });
    _userSubscription = hiveService.userStorage.watchUserModel().listen((_) {
      _reload();
    });
    loadReports();
  }

  final HiveService hiveService;
  StreamSubscription? _transactionsSubscription;
  StreamSubscription? _userSubscription;
  ReportPeriod _selectedPeriod = ReportPeriod.weekly;

  ReportPeriod get selectedPeriod => _selectedPeriod;

  void loadReports() {
    emit(ReportsLoading());
    _reload();
  }

  void changePeriod(ReportPeriod period) {
    if (selectedPeriod == period) return;
    _selectedPeriod = period;
    emit(ReportsLoading());
    _reload();
  }

  void _reload() {
    if (isClosed) return;
    try {
      final transactions = hiveService.getTransactionsUnsorted();
      final barData = ReportsDataHelper.buildBarChartData(
        transactions,
        _selectedPeriod,
      );
      final pieItems = ReportsDataHelper.buildPieChartData(
        transactions,
        _selectedPeriod,
      );
      final statistics = ReportsStatisticsHelper.build(
        transactions,
        _selectedPeriod,
      );
      final categoryNets = ReportsCategoryNetHelper.build(
        transactions,
        _selectedPeriod,
        customCategories: hiveService.getCategories(),
        environments: hiveService.getEnvironmentsUnsorted(),
      );
      final currency =
          hiveService.userStorage.currentUser?.defaultCurrency ?? 'EGP';

      emit(
        ReportsSuccess(
          selectedPeriod: _selectedPeriod,
          barData: barData,
          pieItems: pieItems,
          statistics: statistics,
          categoryNets: categoryNets,
          currency: currency,
        ),
      );
    } catch (_) {
      if (!isClosed) {
        emit(ReportsFailure(currentAppLocalizations().reportsLoadError));
      }
    }
  }

  @override
  Future<void> close() {
    _transactionsSubscription?.cancel();
    _userSubscription?.cancel();
    return super.close();
  }
}
