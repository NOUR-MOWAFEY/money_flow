import 'package:flutter/material.dart';
import 'package:money_flow/features/budget/data/models/budget_limit_item.dart';
import 'package:money_flow/features/budget/views/widgets/history/category_history_row.dart';

class PeriodBreakdownList extends StatelessWidget {
  const PeriodBreakdownList({
    super.key,
    required this.items,
    required this.currency,
    required this.onItemTap,
  });

  final List<BudgetLimitItem> items;
  final String currency;
  final ValueChanged<BudgetLimitItem> onItemTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(
        children: [
          const Divider(color: Colors.white10, height: 1),
          const SizedBox(height: 12),
          ...List.generate(items.length, (index) {
            final item = items[index];
            return Padding(
              padding: EdgeInsets.only(
                bottom: index == items.length - 1 ? 0 : 12,
              ),
              child: CategoryHistoryRow(
                item: item,
                currency: currency,
                onTap: () => onItemTap(item),
              ),
            );
          }),
        ],
      ),
    );
  }
}
