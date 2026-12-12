import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_toggle_switch.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/transactions/data/models/transaction_data_model.dart';

/// Toggle switch bound to [TransactionDataModel.transactionType] that resets
/// the selected category whenever the transaction type changes.
class TransactionTypeToggle extends StatelessWidget {
  const TransactionTypeToggle({super.key, required this.transactionDataModel});

  final TransactionDataModel transactionDataModel;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<CategoryType>(
      valueListenable: transactionDataModel.transactionType,
      builder: (_, currentType, _) => CustomToggleSwitch<CategoryType>(
        current: currentType,
        values: CategoryType.values,
        onChanged: (CategoryType transactionType) {
          transactionDataModel.category.value = null;
          transactionDataModel.transactionType.value = transactionType;
        },
      ),
    );
  }
}
