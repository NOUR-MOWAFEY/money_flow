import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/environments/data/models/environment_expense_model.dart';
import 'package:money_flow/features/environments/view_models/environment_details_cubit/environment_details_state.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class EnvironmentDetailsCubit extends Cubit<EnvironmentDetailsState> {
  EnvironmentDetailsCubit({
    required this.hiveService,
    required this.environmentId,
  }) : super(EnvironmentDetailsInitial()) {
    _expensesSubscription =
        hiveService.watchEnvironmentExpenses().listen((event) {
      final value = event.value;
      if (value is EnvironmentExpenseModel &&
          value.environmentId != environmentId) {
        return;
      }
      loadDetails();
    });
    _envSubscription = hiveService.watchEnvironments().listen((event) {
      if (event.key != null && event.key != environmentId) {
        return;
      }
      loadDetails();
    });
    loadDetails();
  }

  final HiveService hiveService;
  final String environmentId;
  StreamSubscription? _expensesSubscription;
  StreamSubscription? _envSubscription;

  void loadDetails() {
    if (isClosed) return;
    try {
      final env = hiveService.getEnvironment(environmentId);
      if (env == null) {
        emit(
          EnvironmentDetailsFailure(
            currentAppLocalizations().envNotFound,
          ),
        );
        return;
      }
      final expenses =
          hiveService.environmentStorage.getExpensesForEnvironment(
            environmentId,
          );
      emit(
        EnvironmentDetailsSuccess(
          environment: env,
          expenses: expenses,
        ),
      );
    } catch (_) {
      if (!isClosed) {
        emit(
          EnvironmentDetailsFailure(
            currentAppLocalizations().envDetailsLoadError,
          ),
        );
      }
    }
  }

  Future<void> addExpense({
    required String title,
    required double amount,
    DateTime? date,
  }) async {
    final currentState = state;
    if (currentState is! EnvironmentDetailsSuccess) return;

    try {
      final expense = EnvironmentExpenseModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        environmentId: environmentId,
        title: title.trim(),
        amount: amount,
        date: date ?? DateTime.now(),
      );

      await hiveService.environmentStorage.addExpense(
        expense,
        currentState.environment,
      );
      loadDetails();
    } catch (_) {
      emit(
        EnvironmentDetailsFailure(
          currentAppLocalizations().envAddExpenseError,
        ),
      );
    }
  }

  Future<void> deleteExpense(EnvironmentExpenseModel expense) async {
    final currentState = state;
    if (currentState is! EnvironmentDetailsSuccess) return;

    try {
      await hiveService.environmentStorage.deleteExpense(
        expense,
        currentState.environment,
      );
      loadDetails();
    } catch (_) {
      emit(
        EnvironmentDetailsFailure(
          currentAppLocalizations().envDeleteExpenseError,
        ),
      );
    }
  }

  Future<void> updateExpense({
    required EnvironmentExpenseModel expense,
    required String title,
    required double amount,
    DateTime? date,
  }) async {
    final currentState = state;
    if (currentState is! EnvironmentDetailsSuccess) return;

    try {
      await hiveService.environmentStorage.updateExpense(
        expense,
        currentState.environment,
        title: title.trim(),
        amount: amount,
        date: date,
      );
      loadDetails();
    } catch (_) {
      emit(
        EnvironmentDetailsFailure(
          currentAppLocalizations().envUpdateExpenseError,
        ),
      );
    }
  }

  Future<void> topUp({
    required double amount,
    required bool deductFromMainBalance,
  }) async {
    final currentState = state;
    if (currentState is! EnvironmentDetailsSuccess) return;

    try {
      await hiveService.environmentStorage.topUpEnvironment(
        currentState.environment,
        amount,
      );

      if (deductFromMainBalance && amount > 0) {
        final tx = TransactionModel(
          title: 'Top-up: ${currentState.environment.name}',
          amount: amount,
          date: DateTime.now(),
          isExpense: true,
          environmentId: currentState.environment.id,
        );
        await hiveService.transactionStorage.addTransaction(tx);
      }

      loadDetails();
    } catch (_) {
      emit(
        EnvironmentDetailsFailure(
          currentAppLocalizations().envAddFundsError,
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _expensesSubscription?.cancel();
    _envSubscription?.cancel();
    return super.close();
  }
}
