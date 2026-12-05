import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/features/environments/views/create_environment_view.dart';
import 'package:money_flow/features/environments/views/environment_details_view.dart';
import 'package:money_flow/features/environments/views/environments_view.dart';
import 'package:money_flow/features/home/data/total_balance_summary.dart';
import 'package:money_flow/features/home/views/widgets/environments_balance_section.dart';
import 'package:money_flow/features/home/views/widgets/main_balance_details_card.dart';
import 'package:money_flow/features/home/views/widgets/total_balance_hero_card.dart';
import 'package:money_flow/features/transactions_history/views/transactions_history_view.dart';

class TotalBalanceScrollContent extends StatelessWidget {
  const TotalBalanceScrollContent({
    super.key,
    required this.summary,
    required this.currency,
    required this.isHidden,
  });

  final TotalBalanceSummary summary;
  final String currency;
  final bool isHidden;

  void _push(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.viewPadding,
            vertical: 16,
          ),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              TotalBalanceHeroCard(
                totalBalance: summary.totalBalance,
                mainBalance: summary.mainBalance,
                environmentsBalance: summary.environmentsBalance,
                currency: currency,
                activeEnvironmentsCount: summary.activeCount,
                isHidden: isHidden,
              ),
              const SizedBox(height: 20),
              MainBalanceDetailsCard(
                mainBalance: summary.mainBalance,
                currency: currency,
                totalIncome: summary.totalIncome,
                totalExpense: summary.totalExpense,
                transactionCount: summary.transactionCount,
                isHidden: isHidden,
                onTapHistory: () =>
                    _push(context, const TransactionsHistoryView()),
              ),
              const SizedBox(height: 24),
            ]),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.viewPadding,
          ),
          sliver: EnvironmentsBalanceSection(
            environments: summary.environments,
            currency: currency,
            isHidden: isHidden,
            onTapEnvironment: (id) =>
                _push(context, EnvironmentDetailsView(environmentId: id)),
            onManageEnvironments: () =>
                _push(context, const EnvironmentsView()),
            onCreateEnvironment: () =>
                _push(context, const CreateEnvironmentView()),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 56)),
      ],
    );
  }
}
