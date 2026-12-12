import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/features/transactions_history/view_model/transactions_history_cubit/transactions_history_cubit.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_active_chips.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_empty_body.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_failure_body.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_filter_bar.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_header.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_list.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_loading_body.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_search_bar.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_summary_card.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_type_toggle.dart';
import 'package:sliver_tools/sliver_tools.dart';

class TransactionsHistoryViewBody extends StatelessWidget {
  const TransactionsHistoryViewBody({super.key, this.scrollController});

  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.viewPadding,
      ),
      child: CustomScrollView(
        controller: scrollController,
        slivers: [
          const SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TransactionsHistoryHeader(),
                TransactionsHistorySearchBar(),
                SizedBox(height: 14),
                TransactionsHistoryTypeToggle(),
                SizedBox(height: 14),
                TransactionsHistoryFilterBar(),
                TransactionsHistoryActiveChips(),
              ],
            ),
          ),
          BlocBuilder<TransactionsHistoryCubit, TransactionsHistoryState>(
            builder: (context, state) {
              if (state is TransactionsHistoryLoading) {
                return const SliverToBoxAdapter(
                  child: TransactionsHistoryLoadingBody(),
                );
              } else if (state is TransactionsHistoryFailure) {
                return SliverToBoxAdapter(
                  child: TransactionsHistoryFailureBody(message: state.message),
                );
              } else if (state is TransactionsHistorySuccess) {
                if (state.isEmpty) {
                  return SliverToBoxAdapter(
                    child: TransactionsHistoryEmptyBody(
                      hasTransactionsInDb: state.hasTransactionsInDb,
                    ),
                  );
                }
                return MultiSliver(
                  children: [
                    SliverToBoxAdapter(
                      child: TransactionsHistorySummaryCard(
                        totalCount: state.filteredTransactions.length,
                        totalIncome: state.totalIncome,
                        totalExpense: state.totalExpense,
                        netBalance: state.netBalance,
                      ),
                    ),
                    TransactionsHistoryList(
                      items: state.flattenedItems,
                      findCategory: state.findCategory,
                      isEnvironmentActive: state.isTransactionEnvironmentActive,
                    ),
                  ],
                );
              }
              return const SliverToBoxAdapter(child: SizedBox.shrink());
            },
          ),
          const SliverToBoxAdapter(
            child: SizedBox(
              height: AppDimensions.viewBottomSpaceWithFlaoting + 30,
            ),
          ),
        ],
      ),
    );
  }
}
