import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/recurring_processor_service.dart';
import 'package:money_flow/features/settings/data/models/recurring_transaction_data_model.dart';
import 'package:money_flow/features/settings/data/models/recurring_transaction_model.dart';

part 'new_recurring_transaction_state.dart';

class NewRecurringTransactionCubit extends Cubit<NewRecurringTransactionState> {
  NewRecurringTransactionCubit(this.hiveService)
      : dataModel = RecurringTransactionDataModel.initial(),
        super(NewRecurringTransactionInitial());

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

  Future<void> saveRecurringTransaction() async {
    final error = validate();
    if (error != null) {
      emit(NewRecurringTransactionFailure(error));
      emit(NewRecurringTransactionInitial());
      return;
    }

    emit(NewRecurringTransactionLoading());

    try {
      final categoryTitle = dataModel.category.value!.title;
      final model = RecurringTransactionModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: categoryTitle,
        amount: double.parse(dataModel.amountController.text.trim()),
        type: dataModel.type.value,
        categoryTitle: categoryTitle,
        frequency: dataModel.frequency.value,
        startDate: dataModel.startDate.value,
        endDate: dataModel.endDate.value,
        isActive: true,
      );

      await hiveService.addRecurringTransaction(model);
      await RecurringProcessorService.instance
          .processDueRecurringTransactions(hiveService);
      emit(NewRecurringTransactionSuccess());
    } catch (_) {
      emit(NewRecurringTransactionFailure(
        currentAppLocalizations().recurringSaveError,
      ));
      emit(NewRecurringTransactionInitial());
    }
  }

  @override
  Future<void> close() {
    dataModel.dispose();
    return super.close();
  }
}
