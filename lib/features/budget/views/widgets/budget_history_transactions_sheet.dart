import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/budget/data/models/budget_limit_item.dart';
import 'package:money_flow/features/budget/views/widgets/history/transaction_sheet_tile.dart';
import 'package:money_flow/features/budget/views/widgets/history/transactions_sheet_header.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class BudgetHistoryTransactionsSheet extends StatelessWidget {
  const BudgetHistoryTransactionsSheet({
    super.key,
    required this.item,
    required this.periodLabel,
    required this.currency,
    required this.transactions,
  });

  final BudgetLimitItem item;
  final String periodLabel;
  final String currency;
  final List<TransactionModel> transactions;

  static Future<void> show(
    BuildContext context, {
    required BudgetLimitItem item,
    required String periodLabel,
    required String currency,
    required List<TransactionModel> transactions,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: context.palette.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => BudgetHistoryTransactionsSheet(
        item: item,
        periodLabel: periodLabel,
        currency: currency,
        transactions: transactions,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: palette.subtleBorder,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TransactionsSheetHeader(
                item: item,
                periodLabel: periodLabel,
                currency: currency,
              ),
              const SizedBox(height: 16),
              Divider(color: palette.divider, height: 1),
              const SizedBox(height: 12),
              if (transactions.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 28),
                  child: Center(
                    child: CustomText(
                      context.l10n.budgetHistoryNoExpenses,
                      color: palette.textMuted,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                )
              else
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: transactions.length,
                    separatorBuilder: (_, _) =>
                        Divider(color: palette.divider, height: 1),
                    itemBuilder: (context, index) => TransactionSheetTile(
                      transaction: transactions[index],
                      currency: currency,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
