import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_button.dart';
import 'package:money_flow/core/widgets/custom_empty_state.dart';
import 'package:money_flow/features/transactions/views/add_transaction_view.dart';
import 'package:money_flow/features/transactions_history/view_model/transactions_history_cubit/transactions_history_cubit.dart';

class TransactionsHistoryEmptyBody extends StatelessWidget {
  const TransactionsHistoryEmptyBody({
    super.key,
    required this.hasTransactionsInDb,
  });

  final bool hasTransactionsInDb;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    return CustomEmptyState(
      icon: hasTransactionsInDb
          ? Icons.filter_alt_off_outlined
          : Icons.receipt_long_outlined,
      iconSize: 36,
      iconColor: palette.textMuted,
      iconBackgroundColor: palette.surface,
      title: hasTransactionsInDb
          ? l10n.historyNoMatching
          : l10n.historyNoTransactions,
      subtitle: hasTransactionsInDb
          ? l10n.historyNoMatchingSubtitle
          : l10n.historyNoTransactionsSubtitle,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      action: hasTransactionsInDb
          ? CustomButton(
              title: l10n.historyResetFilters,
              width: 160,
              onTap: () {
                context.read<TransactionsHistoryCubit>().resetFilters();
              },
            )
          : CustomButton(
              title: l10n.txAddTitle,
              width: 180,
              onTap: () {
                Navigator.of(context, rootNavigator: true).push(
                  MaterialPageRoute(
                    builder: (context) => const AddTransactionView(),
                  ),
                );
              },
            ),
    );
  }
}
