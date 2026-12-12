import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/features/settings/view_model/auto_keyboard_cubit/auto_keyboard_cubit.dart';
import 'package:money_flow/features/transactions/data/models/transaction_data_model.dart';
import 'package:money_flow/features/transactions/views/widgets/add_transaction_view_buttons.dart';
import 'package:money_flow/features/transactions/views/widgets/transaction_fields.dart';
import 'package:money_flow/features/transactions/views/widgets/transaction_type_toggle.dart';

class AddTransactionViewBody extends StatefulWidget {
  const AddTransactionViewBody({
    super.key,
    this.initialCategoryTitle,
    this.initialIsExpense,
    this.initialAmount,
  });

  final String? initialCategoryTitle;
  final bool? initialIsExpense;
  final double? initialAmount;

  @override
  State<AddTransactionViewBody> createState() => _AddTransactionViewBodyState();
}

class _AddTransactionViewBodyState extends State<AddTransactionViewBody> {
  late final TransactionDataModel _transactionDataModel;

  @override
  void initState() {
    super.initState();
    _transactionDataModel = TransactionDataModel.initial(
      initialCategoryTitle: widget.initialCategoryTitle,
      initialIsExpense: widget.initialIsExpense,
      initialAmount: widget.initialAmount,
    );
  }

  @override
  void dispose() {
    _transactionDataModel.dispose();
    super.dispose();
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
            TransactionTypeToggle(transactionDataModel: _transactionDataModel),
            const SizedBox(height: 32),
            BlocProvider(
              create: (_) => AutoKeyboardCubit(),
              child: BlocBuilder<AutoKeyboardCubit, bool>(
                builder: (context, autoShowKeyboard) {
                  return TransactionFields(
                    addTransactionModel: _transactionDataModel,
                    showPinnedCategories: true,
                    autofocusAmount: autoShowKeyboard,
                  );
                },
              ),
            ),
            const SizedBox(height: 28),
            AddTransactionViewButtons(
              addTransactionModel: _transactionDataModel,
            ),
            const SizedBox(height: AppDimensions.viewBottomSpace),
          ],
        ),
      ),
    );
  }
}
