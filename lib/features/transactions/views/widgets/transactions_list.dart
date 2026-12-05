import 'package:flutter/material.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';
import 'package:money_flow/features/transactions/views/widgets/transaction_tile.dart';
import 'package:money_flow/features/transactions/views/widgets/transactions_list_header.dart';
import 'package:sliver_tools/sliver_tools.dart';

class TransactionsList extends StatelessWidget {
  const TransactionsList({
    super.key,
    required this.transactions,
    required this.findCategory,
    this.isEnvironmentActive,
    this.maxItems = 10,
  });

  final List<TransactionModel> transactions;
  final CategoryModel Function(String title, bool isExpense) findCategory;
  final bool Function(TransactionModel transaction)? isEnvironmentActive;
  final int maxItems;

  @override
  Widget build(BuildContext context) {
    final itemCount = transactions.length < maxItems
        ? transactions.length
        : maxItems;
    return MultiSliver(
      children: [
        const SliverToBoxAdapter(child: TransactionsListHeader()),

        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          sliver: SliverList.builder(
            itemCount: itemCount,
            itemBuilder: (context, index) {
              final transaction = transactions[index];
              return TransactionTile(
                transactionModel: transaction,
                category: findCategory(
                  transaction.title,
                  transaction.isExpense,
                ),
                isEnvironmentActive: isEnvironmentActive?.call(transaction),
                index: index,
              );
            },
          ),
        ),
      ],
    );
  }
}
