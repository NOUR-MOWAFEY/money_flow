import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/transactions_history/data/models/transaction_sort_option.dart';

class TransactionsHistorySortSheet extends StatelessWidget {
  const TransactionsHistorySortSheet({
    super.key,
    required this.currentSort,
    required this.onSelected,
  });

  final TransactionSortOption currentSort;
  final ValueChanged<TransactionSortOption> onSelected;

  static Future<void> show(
    BuildContext context, {
    required TransactionSortOption currentSort,
    required ValueChanged<TransactionSortOption> onSelected,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: context.palette.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => TransactionsHistorySortSheet(
        currentSort: currentSort,
        onSelected: onSelected,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SafeArea(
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
            CustomText(
              context.l10n.historySortTransactions,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            ...TransactionSortOption.values.map((sortOption) {
              final isSelected = currentSort == sortOption;
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  _getSortIcon(sortOption),
                  color: isSelected ? palette.primary : palette.textSecondary,
                ),
                title: CustomText(
                  sortOption.localizedLabel(context.l10n),
                  style: TextStyle(
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    color: isSelected ? palette.primary : palette.text,
                  ),
                ),
                trailing: isSelected
                    ? Icon(Icons.check_circle, color: palette.primary)
                    : null,
                onTap: () {
                  Navigator.pop(context);
                  onSelected(sortOption);
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  IconData _getSortIcon(TransactionSortOption option) {
    switch (option) {
      case TransactionSortOption.dateDesc:
        return Icons.calendar_today;
      case TransactionSortOption.dateAsc:
        return Icons.history;
      case TransactionSortOption.amountDesc:
        return Icons.arrow_upward_rounded;
      case TransactionSortOption.amountAsc:
        return Icons.arrow_downward_rounded;
    }
  }
}
