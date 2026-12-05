import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_loading.dart';
import 'package:money_flow/features/environments/view_models/environments_cubit/environments_cubit.dart';
import 'package:money_flow/features/environments/view_models/environments_cubit/environments_state.dart';
import 'package:money_flow/features/home/data/total_balance_summary.dart';
import 'package:money_flow/features/home/view_models/balance_visibility_cubit/balance_visibility_cubit.dart';
import 'package:money_flow/features/home/views/widgets/total_balance_scroll_content.dart';
import 'package:money_flow/features/transactions/view_models/transactions_cubit/transactions_cubit.dart';

class TotalBalanceViewBody extends StatefulWidget {
  const TotalBalanceViewBody({super.key});

  @override
  State<TotalBalanceViewBody> createState() => _TotalBalanceViewBodyState();
}

class _TotalBalanceViewBodyState extends State<TotalBalanceViewBody> {
  late final Stream<BoxEvent> _userStream;

  @override
  void initState() {
    super.initState();
    _userStream = HiveService.watchUserModel();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<BoxEvent>(
      stream: _userStream,
      builder: (context, _) {
        final currency = HiveService.getUserModel()?.defaultCurrency ?? 'EGP';

        return BlocBuilder<TransactionsCubit, TransactionsState>(
          builder: (context, txState) {
            return BlocBuilder<EnvironmentsCubit, EnvironmentsState>(
              builder: (context, envState) {
                if (txState is TransactionsLoading ||
                    envState is EnvironmentsLoading) {
                  return const CustomLoading();
                }

                final summary =
                    TotalBalanceSummary.fromStates(txState, envState);

                return BlocBuilder<BalanceVisibilityCubit, bool>(
                  builder: (context, isHidden) {
                    return TotalBalanceScrollContent(
                      summary: summary,
                      currency: currency,
                      isHidden: isHidden,
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
