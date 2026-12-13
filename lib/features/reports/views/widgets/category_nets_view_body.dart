import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/reports/view_models/category_nets_cubit/category_nets_cubit.dart';
import 'package:money_flow/features/reports/views/widgets/category_net_tile.dart';
import 'package:money_flow/features/reports/views/widgets/category_nets_filter_chips.dart';
import 'package:money_flow/features/reports/views/widgets/category_nets_summary_bar.dart';
import 'package:money_flow/features/reports/views/widgets/reports_animated_toggle.dart';
import 'package:money_flow/features/reports/views/widgets/reports_card.dart';
import 'package:money_flow/features/reports/views/widgets/reports_failure_body.dart';
import 'package:money_flow/features/reports/views/widgets/reports_loading_body.dart';

class CategoryNetsViewBody extends StatelessWidget {
  const CategoryNetsViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoryNetsCubit, CategoryNetsState>(
      builder: (context, state) {
        final cubit = context.read<CategoryNetsCubit>();

        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.viewPadding,
          ),
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(child: SizedBox(height: 12)),
              SliverToBoxAdapter(
                child: Center(
                  child: ReportsAnimatedToggle(
                    selectedPeriod: cubit.selectedPeriod,
                    onChange: cubit.changePeriod,
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 20)),
              if (state is CategoryNetsSuccess) ...[
                SliverToBoxAdapter(
                  child: CategoryNetsSummaryBar(
                    totalNetIncome: state.totalNetIncome,
                    totalNetExpense: state.totalNetExpense,
                    currency: state.currency,
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
                SliverToBoxAdapter(
                  child: CategoryNetsFilterChips(selectedFilter: state.filter),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
                if (state.items.isEmpty)
                  SliverToBoxAdapter(
                    child: ReportsCard(
                      child: Center(
                        child: CustomText(
                          context.l10n.reportsNoCategoriesFilter,
                          color: context.palette.textMuted,
                          style: const TextStyle(fontSize: 14),
                        ),
                      ),
                    ),
                  )
                else
                  DecoratedSliver(
                    decoration: BoxDecoration(
                      color: context.palette.surface,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    sliver: SliverPadding(
                      padding: const EdgeInsets.all(20),
                      sliver: SliverList.separated(
                        itemCount: state.items.length,
                        separatorBuilder: (_, _) =>
                            Divider(height: 22, color: context.palette.divider),
                        itemBuilder: (_, index) => CategoryNetTile(
                          item: state.items[index],
                          currency: state.currency,
                        ),
                      ),
                    ),
                  ),
              ] else if (state is CategoryNetsFailure)
                SliverToBoxAdapter(
                  child: ReportsFailureBody(message: state.message),
                )
              else
                const SliverToBoxAdapter(child: ReportsLoadingBody()),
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
