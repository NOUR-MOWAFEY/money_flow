import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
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
    final l10n = context.l10n;
    if (!state.hasAnyBudgets) {
      return SliverToBoxAdapter(
        child: BudgetHistoryEmptyState(
          icon: Icons.account_balance_wallet_outlined,
          message: l10n.budgetHistoryEmptyAll,
        ),
      );
    }

    if (!state.hasBudgetsForPeriod || state.periods.isEmpty) {
      return SliverToBoxAdapter(
        child: BudgetHistoryEmptyState(
          icon: Icons.history_toggle_off_rounded,
          message: state.selectedPeriod == BudgetPeriod.monthly
              ? l10n.budgetHistoryEmptyMonthly
              : l10n.budgetHistoryEmptyWeekly,
        ),
      );
    }

    final isSingleCategory =
        state.selectedCategoryTitle != null ||
        state.budgetsForPeriod.length == 1;
    final sectionTitle = state.selectedCategoryTitle != null
        ? l10n.budgetHistoryCategoryTitle(
            context.localizedCategoryTitle(state.selectedCategoryTitle!),
          )
        : l10n.budgetHistoryAllBudgets;
    final periodLabel = state.selectedPeriod == BudgetPeriod.monthly
        ? l10n.budgetHistoryMonthUnit(state.periods.length)
        : l10n.budgetHistoryWeekUnit(state.periods.length);

    final displayCurrency = context.localizedCurrency(state.currency);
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
                currency: displayCurrency,
                periodType: state.selectedPeriod,
              ),
              const SizedBox(height: 16),
              BudgetHistoryChart(
                periods: state.periods,
                currency: displayCurrency,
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
          currency: displayCurrency,
          allTransactions: state.transactions,
          isSingleCategory: isSingleCategory,
          selectedCategoryTitle: state.selectedCategoryTitle,
        ),
      ],
    );
  }
}
