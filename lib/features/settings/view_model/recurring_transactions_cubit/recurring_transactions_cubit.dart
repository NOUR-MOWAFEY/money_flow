import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/recurring_processor_service.dart';
import 'package:money_flow/features/settings/data/models/recurring_transaction_model.dart';

part 'recurring_transactions_state.dart';

class RecurringTransactionsCubit extends Cubit<RecurringTransactionsState> {
  RecurringTransactionsCubit(this.hiveService)
    : super(RecurringTransactionsInitial()) {
    _subscription = hiveService.watchRecurringTransactions().listen((_) {
      getRecurringTransactions();
    });
    getRecurringTransactions();
  }

  final HiveService hiveService;
  StreamSubscription? _subscription;

  void getRecurringTransactions() {
    if (isClosed) return;
    if (state is RecurringTransactionsInitial) {
      emit(RecurringTransactionsLoading());
    }
    try {
      final transactions = hiveService.getRecurringTransactions();
      emit(RecurringTransactionsLoaded(recurringTransactions: transactions));
    } catch (_) {
      if (!isClosed) {
        emit(
          RecurringTransactionsFailure(
            currentAppLocalizations().recurringLoadError,
          ),
        );
      }
    }
  }

  Future<void> toggleStatus(RecurringTransactionModel recurring) async {
    try {
      await hiveService.toggleRecurringTransaction(recurring);
      if (recurring.isActive) {
        await RecurringProcessorService.instance
            .processDueRecurringTransactions(hiveService);
      }
    } catch (_) {
      if (!isClosed) {
        emit(
          RecurringTransactionsFailure(
            currentAppLocalizations().recurringStatusUpdateError,
          ),
        );
      }
    }
  }

  Future<void> deleteRecurring(RecurringTransactionModel recurring) async {
    try {
      await hiveService.deleteRecurringTransaction(recurring);
    } catch (_) {
      if (!isClosed) {
        emit(
          RecurringTransactionsFailure(
            currentAppLocalizations().recurringDeleteError,
          ),
        );
      }
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
