import 'package:flutter/material.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';
import 'package:money_flow/features/transactions_history/view_model/transactions_history_cubit/transactions_history_cubit.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_date_header.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_tile.dart';

class TransactionsHistoryList extends StatelessWidget {
  const TransactionsHistoryList({
    super.key,
    required this.items,
    required this.findCategory,
    this.isEnvironmentActive,
  });

  final List<TransactionsHistoryListItem> items;
  final CategoryModel Function(String title, bool isExpense) findCategory;
  final bool Function(TransactionModel transaction)? isEnvironmentActive;

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return switch (item) {
          TransactionsHistoryDateHeaderItem(:final date, :final dayTotal) =>
            TransactionsHistoryDateHeader(date: date, dayTotal: dayTotal),
          TransactionsHistoryTransactionItem(:final transaction) =>
            TransactionsHistoryTile(
              transactionModel: transaction,
              category: findCategory(transaction.title, transaction.isExpense),
              isEnvironmentActive: isEnvironmentActive?.call(transaction),
            ),
        };
      },
    );
  }
}
