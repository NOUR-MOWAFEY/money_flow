import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/transactions/data/models/transaction_data_model.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';
import 'package:money_flow/features/transactions/view_models/transactions_cubit/transactions_cubit.dart';
import 'package:money_flow/features/transactions/views/widgets/edit_transaction_view_buttons.dart';
import 'package:money_flow/features/transactions/views/widgets/transaction_fields.dart';
import 'package:money_flow/features/transactions/views/widgets/transaction_type_toggle.dart';

class EditTransactionViewBody extends StatefulWidget {
  const EditTransactionViewBody({
    super.key,
    required this.transactionModel,
    this.showTypeToggle = true,
    this.onSave,
  });

  final TransactionModel transactionModel;
  final bool showTypeToggle;
  final Future<void> Function(TransactionDataModel dataModel)? onSave;

  @override
  State<EditTransactionViewBody> createState() =>
      _EditTransactionViewBodyState();
}

class _EditTransactionViewBodyState extends State<EditTransactionViewBody> {
  late final TransactionDataModel _transactionDataModel;

  @override
  void initState() {
    super.initState();
    _transactionDataModel = TransactionDataModel.fromModel(
      widget.transactionModel,
      resolvedCategory: _resolveCategoryFromCubit(),
    );
  }

  @override
  void dispose() {
    _transactionDataModel.dispose();
    super.dispose();
  }

  CategoryModel? _resolveCategoryFromCubit() {
    try {
      final cubitState = context.read<TransactionsCubit>().state;
      if (cubitState is TransactionsSuccess) {
        return cubitState.findCategory(
          widget.transactionModel.title,
          widget.transactionModel.isExpense,
        );
      }
    } catch (_) {}
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.viewPadding,
        ),
        child: ListView(
          children: [
            const SizedBox(height: 18),

            // Optional toggle (hidden when editing single-type expenses like in environments).
            if (widget.showTypeToggle) ...[
              TransactionTypeToggle(
                transactionDataModel: _transactionDataModel,
              ),
              const SizedBox(height: 32),
            ],

            TransactionFields(addTransactionModel: _transactionDataModel),
            const SizedBox(height: 28),
            EditTransactionViewButtons(
              transactionModel: widget.transactionModel,
              transactionDataModel: _transactionDataModel,
              onSave: widget.onSave,
            ),
          ],
        ),
      ),
    );
  }
}
