import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/settings/data/models/recurring_transaction_data_model.dart';
import 'package:money_flow/features/settings/data/models/recurring_transaction_model.dart';

part 'edit_recurring_transaction_state.dart';

class EditRecurringTransactionCubit extends Cubit<EditRecurringTransactionState> {
  EditRecurringTransactionCubit(this.recurringTransaction, this.hiveService)
      : dataModel = RecurringTransactionDataModel.fromModel(
          recurringTransaction,
          hiveService,
        ),
        super(EditRecurringTransactionInitial());

  final RecurringTransactionModel recurringTransaction;
  final HiveService hiveService;
  final RecurringTransactionDataModel dataModel;

  String? validate() {
    final l10n = currentAppLocalizations();
    final amount = double.tryParse(dataModel.amountController.text.trim());
    if (amount == null || amount <= 0) {
      return l10n.recurringInvalidAmountError;
    }

    if (dataModel.category.value == null) {
      return l10n.recurringSelectCategoryError;
    }

    if (dataModel.endDate.value != null &&
        dataModel.endDate.value!.isBefore(dataModel.startDate.value)) {
      return l10n.recurringEndBeforeStartError;
    }

    return null;
  }

  Future<void> updateRecurringTransaction() async {
    final error = validate();
    if (error != null) {
      emit(EditRecurringTransactionFailure(error));
      emit(EditRecurringTransactionInitial());
      return;
    }

    emit(EditRecurringTransactionLoading());

    try {
      final categoryTitle = dataModel.category.value!.title;
      await hiveService.updateRecurringTransaction(
        recurringTransaction,
        title: categoryTitle,
        amount: double.parse(dataModel.amountController.text.trim()),
        type: dataModel.type.value,
        categoryTitle: categoryTitle,
        frequency: dataModel.frequency.value,
        startDate: dataModel.startDate.value,
        endDate: dataModel.endDate.value,
      );
      emit(EditRecurringTransactionSuccess());
    } catch (_) {
      emit(EditRecurringTransactionFailure(
        currentAppLocalizations().recurringUpdateError,
      ));
      emit(EditRecurringTransactionInitial());
    }
  }

  Future<void> deleteRecurringTransaction() async {
    emit(EditRecurringTransactionLoading());

    try {
      await hiveService.deleteRecurringTransaction(recurringTransaction);
      emit(EditRecurringTransactionSuccess());
    } catch (_) {
      emit(EditRecurringTransactionFailure(
        currentAppLocalizations().recurringDeleteError,
      ));
      emit(EditRecurringTransactionInitial());
    }
  }

  @override
  Future<void> close() {
    dataModel.dispose();
    return super.close();
  }
}
