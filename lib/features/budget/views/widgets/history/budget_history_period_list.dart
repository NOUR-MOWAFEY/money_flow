import 'package:flutter/material.dart';
import 'package:money_flow/features/budget/data/models/budget_period_history.dart';
import 'package:money_flow/features/budget/views/widgets/budget_history_period_card.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class BudgetHistoryPeriodList extends StatelessWidget {
  const BudgetHistoryPeriodList({
    super.key,
    required this.periods,
    required this.currency,
    required this.allTransactions,
    required this.isSingleCategory,
    this.selectedCategoryTitle,
  });

  final List<BudgetPeriodHistory> periods;
  final String currency;
  final List<TransactionModel> allTransactions;
  final bool isSingleCategory;
  final String? selectedCategoryTitle;

  @override
  Widget build(BuildContext context) {
    return SliverList.separated(
      itemCount: periods.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final period = periods[index];
        return BudgetHistoryPeriodCard(
          key: ValueKey(
            '${period.periodType.name}_${period.startDate.toIso8601String()}_${selectedCategoryTitle ?? 'all'}',
          ),
          period: period,
          currency: currency,
          allTransactions: allTransactions,
          isSingleCategory: isSingleCategory,
          initiallyExpanded: index < 2,
        );
      },
    );
  }
}
