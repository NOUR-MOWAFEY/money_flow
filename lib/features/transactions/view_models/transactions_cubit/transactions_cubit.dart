import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/notification_service.dart';
import 'package:money_flow/core/services/recurring_processor_service.dart';
import 'package:money_flow/core/utils/category_resolver.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/data/services/reminder_schedule_helper.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

part 'transactions_state.dart';

class TransactionsCubit extends Cubit<TransactionsState> {
  TransactionsCubit(this.hiveService) : super(TransactionsInitial()) {
    _categoriesSubscription = hiveService.watchCategories().listen((_) {
      _reload();
    });
    _transactionsSubscription = hiveService.watchTransactions().listen((_) {
      _reload();
    });
    _environmentsSubscription = hiveService.watchEnvironments().listen((_) {
      _reload();
    });
    _userSubscription = HiveService.watchUserModel().listen((_) {
      _reload();
    });
  }

  final HiveService hiveService;
  StreamSubscription? _categoriesSubscription;
  StreamSubscription? _transactionsSubscription;
  StreamSubscription? _environmentsSubscription;
  StreamSubscription? _userSubscription;

  void _reload() {
    if (isClosed) return;
    try {
      final transactions = hiveService.getTransactions();
      emit(
        TransactionsSuccess(
          transactions,
          _buildAllCategories(),
          environments: hiveService.getEnvironmentsUnsorted(),
        ),
      );
    } catch (e) {
      emit(
        TransactionsFailure('Failed to load transactions, Please try again'),
      );
    }
  }

  //get all transactions
  Future<void> getAllTransactions() async {
    try {
      // Emit cached in-memory Hive data immediately so the first frame renders without a loading flash.
      final initialTransactions = hiveService.getTransactions();
      emit(
        TransactionsSuccess(
          initialTransactions,
          _buildAllCategories(),
          environments: hiveService.getEnvironmentsUnsorted(),
        ),
      );

      final generatedCount = await RecurringProcessorService.instance
          .processDueRecurringTransactions(hiveService);
      if (generatedCount > 0 && !isClosed) {
        final updatedTransactions = hiveService.getTransactions();
        emit(
          TransactionsSuccess(
            updatedTransactions,
            _buildAllCategories(),
            environments: hiveService.getEnvironmentsUnsorted(),
          ),
        );
      }
    } catch (e) {
      if (!isClosed) {
        emit(
          TransactionsFailure('Failed to load transactions, Please try again'),
        );
      }
    }
  }

  // add transaction
  Future<void> addTransaction(TransactionModel transaction) async {
    try {
      await hiveService.addTransaction(transaction);
      if (isClosed) return;
      _reload();
      await _handleReminderPauseOnLogged(transaction.date);
    } catch (e) {
      if (!isClosed) {
        emit(
          TransactionsFailure('Failed to add transaction, Please try again'),
        );
      }
    }
  }

  Future<void> _handleReminderPauseOnLogged(DateTime transactionDate) async {
    final now = DateTime.now();
    if (!ReminderScheduleHelper.isSameCalendarDay(transactionDate, now)) return;

    await hiveService.userStorage.saveLastTransactionLoggedAt(now);
    final settings = hiveService.userStorage.getReminderSettings();
    if (settings.isEnabled && settings.pauseMode != ReminderPauseMode.off) {
      unawaited(
        NotificationService.instance.syncSchedule(settings, lastLoggedAt: now),
      );
    }
  }

  //delete transaction
  Future<void> deleteTransaction(TransactionModel transaction) async {
    if (hiveService.isTransactionEnvironmentActive(transaction)) {
      emit(
        TransactionsFailure(
          'Environment transactions cannot be deleted directly. Settle or manage the environment instead.',
        ),
      );
      return;
    }
    try {
      await hiveService.deleteTransaction(transaction);
      if (isClosed) return;
      _reload();
    } catch (e) {
      if (!isClosed) {
        emit(
          TransactionsFailure(
            'Failed to delete transaction, Please try again',
          ),
        );
      }
    }
  }

  //edit transaction
  Future<void> editTransaction(
    TransactionModel transaction, {
    String? title,
    double? amount,
    bool? isExpense,
    DateTime? date,
  }) async {
    if (hiveService.isTransactionEnvironmentActive(transaction)) {
      emit(
        TransactionsFailure(
          'Environment transactions cannot be modified directly. Manage the environment instead.',
        ),
      );
      return;
    }
    try {
      await hiveService.editTransaction(
        transaction,
        title: title,
        amount: amount,
        isExpense: isExpense,
        date: date,
      );
      if (isClosed) return;
      _reload();
    } catch (e) {
      log(e.toString());
      if (!isClosed) {
        emit(
          TransactionsFailure('Failed to edit transaction, Please try again'),
        );
      }
    }
  }

  // clear transactions
  Future<void> clearTransactions() async {
    try {
      await hiveService.reset();
      if (isClosed) return;
      _reload();
    } catch (e) {
      if (!isClosed) {
        emit(
          TransactionsFailure(
            'Failed to delete all transactions, Please try again',
          ),
        );
      }
    }
  }

  /// Builds the full category list once: predefined + user-created from Hive.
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
    _userSubscription?.cancel();
    return super.close();
  }
}
