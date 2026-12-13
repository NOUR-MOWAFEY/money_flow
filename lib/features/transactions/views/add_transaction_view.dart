import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/transactions/views/widgets/add_transaction_view_body.dart';

class AddTransactionView extends StatelessWidget {
  const AddTransactionView({
    super.key,
    this.initialCategoryTitle,
    this.initialIsExpense,
    this.initialAmount,
  });

  final String? initialCategoryTitle;
  final bool? initialIsExpense;
  final double? initialAmount;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: context.l10n.txAddTitle),

      body: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: AddTransactionViewBody(
          initialCategoryTitle: initialCategoryTitle,
          initialIsExpense: initialIsExpense,
          initialAmount: initialAmount,
        ),
      ),
    );
  }
}
