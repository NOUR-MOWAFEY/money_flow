import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/widgets/custom_failure_body.dart';
import 'package:money_flow/features/transactions_history/view_model/transactions_history_cubit/transactions_history_cubit.dart';

class TransactionsHistoryFailureBody extends StatelessWidget {
  const TransactionsHistoryFailureBody({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return CustomFailureBody(
      message: message,
      icon: Icons.error_outline,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      onRetry: () {
        context.read<TransactionsHistoryCubit>().loadTransactions();
      },
    );
  }
}
