import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_button.dart';
import 'package:money_flow/core/widgets/custom_empty_state.dart';
import 'package:money_flow/features/transactions/views/add_transaction_view.dart';
import 'package:money_flow/features/transactions_history/view_model/transactions_history_cubit/transactions_history_cubit.dart';

class TransactionsHistoryEmptyBody extends StatelessWidget {
  const TransactionsHistoryEmptyBody({
    super.key,
    required this.hasTransactionsInDb,
  });

  final bool hasTransactionsInDb;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return CustomEmptyState(
      icon: hasTransactionsInDb
          ? Icons.filter_alt_off_outlined
          : Icons.receipt_long_outlined,
      iconSize: 36,
      iconColor: palette.textMuted,
      iconBackgroundColor: palette.surface,
      title: hasTransactionsInDb
          ? 'No matching transactions'
          : 'No transactions yet',
      subtitle: hasTransactionsInDb
          ? 'Try changing your filters or search keywords'
          : 'Add your first transaction to see your history here',
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      action: hasTransactionsInDb
          ? CustomButton(
              title: 'Reset Filters',
              width: 160,
              onTap: () {
                context.read<TransactionsHistoryCubit>().resetFilters();
              },
            )
          : CustomButton(
              title: 'Add Transaction',
              width: 180,
              onTap: () {
                Navigator.of(context, rootNavigator: true).push(
                  MaterialPageRoute(
                    builder: (context) => const AddTransactionView(),
                  ),
                );
              },
            ),
    );
  }
}
