import 'package:flutter/material.dart';
import 'package:money_flow/features/transactions/data/models/transaction_data_model.dart';
import 'package:money_flow/features/transactions/views/widgets/amount_field.dart';
import 'package:money_flow/features/transactions/views/widgets/category_field.dart';
import 'package:money_flow/features/transactions/views/widgets/date_field.dart';
import 'package:money_flow/features/transactions/views/widgets/pinned_categories_bar.dart';

class TransactionFields extends StatelessWidget {
  const TransactionFields({
    super.key,
    required this.addTransactionModel,
    this.showPinnedCategories = false,
    this.autofocusAmount = false,
  });

  final TransactionDataModel addTransactionModel;
  final bool showPinnedCategories;
  final bool autofocusAmount;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // amount field
        AmountField(
          amountController: addTransactionModel.amountController,
          autofocus: autofocusAmount,
        ),

        const SizedBox(height: 32),

        if (showPinnedCategories)
          PinnedCategoriesBar(addTransactionModel: addTransactionModel),

        const SizedBox(height: 16),

        // Category field
        CategoryField(
          transactionType: addTransactionModel.transactionType,
          category: addTransactionModel.category,
        ),

        const SizedBox(height: 12),

        // Date Field
        DateField(date: addTransactionModel.date),
      ],
    );
  }
}
