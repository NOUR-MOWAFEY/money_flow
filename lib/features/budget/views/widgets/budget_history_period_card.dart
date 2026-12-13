import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/budget/data/budget_history_helper.dart';
import 'package:money_flow/features/budget/data/models/budget_limit_item.dart';
import 'package:money_flow/features/budget/data/models/budget_period_history.dart';
import 'package:money_flow/features/budget/views/widgets/budget_history_transactions_sheet.dart';
import 'package:money_flow/features/budget/views/widgets/history/budget_history_progress_bar.dart';
import 'package:money_flow/features/budget/views/widgets/history/period_breakdown_list.dart';
import 'package:money_flow/features/budget/views/widgets/history/period_card_header.dart';
import 'package:money_flow/features/budget/views/widgets/history/period_totals_row.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class BudgetHistoryPeriodCard extends StatefulWidget {
  const BudgetHistoryPeriodCard({
    super.key,
    required this.period,
    required this.currency,
    required this.allTransactions,
    required this.isSingleCategory,
    this.initiallyExpanded = false,
  });

  final BudgetPeriodHistory period;
  final String currency;
  final List<TransactionModel> allTransactions;
  final bool isSingleCategory;
  final bool initiallyExpanded;

  @override
  State<BudgetHistoryPeriodCard> createState() =>
      _BudgetHistoryPeriodCardState();
}

class _BudgetHistoryPeriodCardState extends State<BudgetHistoryPeriodCard> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.initiallyExpanded;
  }

  void _openCategoryTransactions(BudgetLimitItem item) {
    final matching = BudgetHistoryHelper.transactionsForCategoryInPeriod(
      transactions: widget.allTransactions,
      categoryTitle: item.title,
      startDate: widget.period.startDate,
      endDate: widget.period.endDate,
    );

    BudgetHistoryTransactionsSheet.show(
      context,
      item: item,
      periodLabel: widget.period.label,
      currency: widget.currency,
      transactions: matching,
    );
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final period = widget.period;
    final statusColor = period.statusColor;
    final hasBreakdown = !widget.isSingleCategory && period.items.isNotEmpty;

    return Container(
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: period.isCurrent
              ? palette.primary.withValues(alpha: 0.45)
              : palette.subtleBorder,
        ),
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              if (widget.isSingleCategory && period.items.isNotEmpty) {
                _openCategoryTransactions(period.items.first);
              } else if (hasBreakdown) {
                setState(() => _isExpanded = !_isExpanded);
              }
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PeriodCardHeader(
                    period: period,
                    statusColor: statusColor,
                    hasBreakdown: hasBreakdown,
                    isExpanded: _isExpanded,
                  ),
                  const SizedBox(height: 12),
                  PeriodTotalsRow(period: period, currency: widget.currency),
                  const SizedBox(height: 8),
                  BudgetHistoryProgressBar(
                    progress: period.progress,
                    color: statusColor,
                  ),
                  if (widget.isSingleCategory) ...[
                    const SizedBox(height: 8),
                    CustomText(
                      context.l10n.budgetHistoryTapInspect,
                      color: palette.textSubtle,
                      style: const TextStyle(fontSize: 11),
                    ),
                  ],
                ],
              ),
            ),
          ),
          if (hasBreakdown && _isExpanded)
            PeriodBreakdownList(
              items: period.items,
              currency: widget.currency,
              onItemTap: _openCategoryTransactions,
            ),
        ],
      ),
    );
  }
}
