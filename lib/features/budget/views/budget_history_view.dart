import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/budget/data/models/budget_period.dart';
import 'package:money_flow/features/budget/view_models/budget_history_cubit/budget_history_cubit.dart';
import 'package:money_flow/features/budget/views/widgets/budget_history_view_body.dart';

class BudgetHistoryView extends StatelessWidget {
  const BudgetHistoryView({
    super.key,
    this.initialPeriod,
    this.initialCategoryTitle,
  });

  final BudgetPeriod? initialPeriod;
  final String? initialCategoryTitle;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => BudgetHistoryCubit(
        HiveService(),
        initialPeriod: initialPeriod,
        initialCategoryTitle: initialCategoryTitle,
      ),
      child: const Scaffold(
        appBar: CustomAppBar(title: 'Budget History'),
        body: SafeArea(child: BudgetHistoryViewBody()),
      ),
    );
  }
}
