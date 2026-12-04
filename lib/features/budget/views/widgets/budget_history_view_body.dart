import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/features/budget/view_models/budget_history_cubit/budget_history_cubit.dart';
import 'package:money_flow/features/budget/views/widgets/budget_failure_body.dart';
import 'package:money_flow/features/budget/views/widgets/budget_loading_body.dart';
import 'package:money_flow/features/budget/views/widgets/budget_period_toggle.dart';
import 'package:money_flow/features/budget/views/widgets/history/budget_history_success_content.dart';

class BudgetHistoryViewBody extends StatelessWidget {
  const BudgetHistoryViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BudgetHistoryCubit, BudgetHistoryState>(
      builder: (context, state) {
        final cubit = context.read<BudgetHistoryCubit>();

        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.viewPadding,
          ),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    const SizedBox(height: AppDimensions.topSpace),
                    Center(
                      child: BudgetPeriodToggle(
                        selectedPeriod: cubit.selectedPeriod,
                        onChange: cubit.changePeriod,
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
              if (state is BudgetHistoryLoading)
                const SliverToBoxAdapter(child: BudgetLoadingBody())
              else if (state is BudgetHistoryFailure)
                SliverToBoxAdapter(
                  child: BudgetFailureBody(message: state.message),
                )
              else if (state is BudgetHistorySuccess)
                BudgetHistorySuccessContent(state: state, cubit: cubit)
              else
                const SliverToBoxAdapter(child: BudgetLoadingBody()),
              const SliverToBoxAdapter(
                child: SizedBox(height: AppDimensions.viewBottomSpace),
              ),
            ],
          ),
        );
      },
    );
  }
}
