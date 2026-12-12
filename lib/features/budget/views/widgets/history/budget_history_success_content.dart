import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/active_count_badge.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/budget/data/models/budget_period.dart';
import 'package:money_flow/features/budget/view_models/budget_history_cubit/budget_history_cubit.dart';
import 'package:money_flow/features/budget/views/widgets/budget_history_category_filter.dart';
import 'package:money_flow/features/budget/views/widgets/budget_history_chart.dart';
import 'package:money_flow/features/budget/views/widgets/budget_history_summary_card.dart';
import 'package:money_flow/features/budget/views/widgets/history/budget_history_empty_state.dart';
import 'package:money_flow/features/budget/views/widgets/history/budget_history_period_list.dart';
import 'package:sliver_tools/sliver_tools.dart';

class BudgetHistorySuccessContent extends StatelessWidget {
  const BudgetHistorySuccessContent({
    super.key,
    required this.state,
    required this.cubit,
  });

  final BudgetHistorySuccess state;
  final BudgetHistoryCubit cubit;

  @override
  Widget build(BuildContext context) {
    if (!state.hasAnyBudgets) {
      return const SliverToBoxAdapter(
        child: BudgetHistoryEmptyState(
          icon: Icons.account_balance_wallet_outlined,
          message: 'No budgets yet.\nCreate a budget first to track your spending history.',
        ),
      );
    }

    if (!state.hasBudgetsForPeriod || state.periods.isEmpty) {
      final periodName = state.selectedPeriod.title.toLowerCase();
      return SliverToBoxAdapter(
        child: BudgetHistoryEmptyState(
          icon: Icons.history_toggle_off_rounded,
          message:
              'No $periodName budgets found.\nSwitch period or add a $periodName budget.',
        ),
      );
    }

    final isSingleCategory =
        state.selectedCategoryTitle != null ||
        state.budgetsForPeriod.length == 1;
    final sectionTitle = state.selectedCategoryTitle != null
        ? '${state.selectedCategoryTitle} Budget'
        : 'All Budgets';
    final periodUnit = state.selectedPeriod == BudgetPeriod.monthly
        ? 'Month'
        : 'Week';
    final periodLabel = state.periods.length == 1
        ? periodUnit
        : '${periodUnit}s';

    return MultiSliver(
      children: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (state.budgetsForPeriod.length > 1) ...[
                BudgetHistoryCategoryFilter(
                  budgets: state.budgetsForPeriod,
                  selectedCategoryTitle: state.selectedCategoryTitle,
                  onSelected: cubit.selectCategory,
                  hiveService: cubit.hiveService,
                ),
                const SizedBox(height: 16),
              ],
              BudgetHistorySummaryCard(
                summary: state.summary,
                currency: state.currency,
                periodType: state.selectedPeriod,
              ),
              const SizedBox(height: 16),
              BudgetHistoryChart(
                periods: state.periods,
                currency: state.currency,
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  CustomText(
                    sectionTitle,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  ActiveCountBadge(
                    count: state.periods.length,
                    label: periodLabel,
                    icon: Icons.calendar_month_rounded,
                    color: context.palette.primary,
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
        BudgetHistoryPeriodList(
          periods: state.periods,
          currency: state.currency,
          allTransactions: state.transactions,
          isSingleCategory: isSingleCategory,
          selectedCategoryTitle: state.selectedCategoryTitle,
        ),
      ],
    );
  }
}
