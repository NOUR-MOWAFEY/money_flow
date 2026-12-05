import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/features/budget/view_models/budget_cubit/budget_cubit.dart';
import 'package:money_flow/features/budget/views/widgets/budget_failure_body.dart';
import 'package:money_flow/features/budget/views/widgets/budget_header.dart';
import 'package:money_flow/features/budget/views/widgets/budget_loading_body.dart';
import 'package:money_flow/features/budget/views/widgets/budget_success_body.dart';

class BudgetViewBody extends StatelessWidget {
  const BudgetViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BudgetCubit, BudgetState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.viewPadding,
          ),
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: BudgetHeader()),
              if (state is BudgetSuccess)
                BudgetSuccessBody(items: state.items)
              else if (state is BudgetFailure)
                SliverToBoxAdapter(
                  child: BudgetFailureBody(message: state.message),
                )
              else
                const SliverToBoxAdapter(child: BudgetLoadingBody()),
              const SliverToBoxAdapter(
                child: SizedBox(height: AppDimensions.viewBottomSpaceWithFlaoting),
              ),
            ],
          ),
        );
      },
    );
  }
}
