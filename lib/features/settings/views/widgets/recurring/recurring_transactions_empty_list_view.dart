import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/widgets/custom_empty_state.dart';

class RecurringTransactionsEmptyListView extends StatelessWidget {
  const RecurringTransactionsEmptyListView({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomEmptyState(
      icon: Icons.repeat_rounded,
      iconSize: 64,
      iconColor: AppColors.grey,
      title: 'No Recurring Transactions',
      subtitle:
          'Add subscriptions, rent, salaries, or any regular repeating expenses and income.',
      subtitleColor: AppColors.grey,
      padding: EdgeInsets.all(32.0),
    );
  }
}
