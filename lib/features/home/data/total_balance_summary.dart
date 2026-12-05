import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/environments/view_models/environments_cubit/environments_state.dart';
import 'package:money_flow/features/transactions/view_models/transactions_cubit/transactions_cubit.dart';

class TotalBalanceSummary {
  const TotalBalanceSummary({
    required this.mainBalance,
    required this.totalIncome,
    required this.totalExpense,
    required this.transactionCount,
    required this.environments,
    required this.environmentsBalance,
    required this.activeCount,
  });

  final double mainBalance;
  final double totalIncome;
  final double totalExpense;
  final int transactionCount;
  final List<EnvironmentModel> environments;
  final double environmentsBalance;
  final int activeCount;

  double get totalBalance => mainBalance + environmentsBalance;

  factory TotalBalanceSummary.fromStates(
    TransactionsState txState,
    EnvironmentsState envState,
  ) {
    return TotalBalanceSummary(
      mainBalance: txState is TransactionsSuccess ? txState.balance : 0.0,
      totalIncome: txState is TransactionsSuccess ? txState.totalIncome : 0.0,
      totalExpense: txState is TransactionsSuccess ? txState.totalExpense : 0.0,
      transactionCount:
          txState is TransactionsSuccess ? txState.transactions.length : 0,
      environments: envState is EnvironmentsSuccess
          ? envState.environments
          : const <EnvironmentModel>[],
      environmentsBalance: envState is EnvironmentsSuccess
          ? envState.totalIsolatedBalance
          : 0.0,
      activeCount: envState is EnvironmentsSuccess ? envState.activeCount : 0,
    );
  }
}
