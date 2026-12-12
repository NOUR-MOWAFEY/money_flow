import 'package:flutter/material.dart';
import 'package:money_flow/features/transactions/views/add_transaction_view.dart';
import 'package:money_flow/features/transactions/views/widgets/custom_floating_action_button.dart';
import 'package:money_flow/features/transactions_history/view_model/transactions_history_scroll_controller.dart';
import 'package:money_flow/features/transactions_history/views/widgets/scroll_to_top_button.dart';

/// Floating action buttons for the transactions history screen, showing a
/// scroll-to-top shortcut above the primary add-transaction FAB.
class TransactionsHistoryFloatingActions extends StatelessWidget {
  const TransactionsHistoryFloatingActions({
    super.key,
    required this.scrollController,
  });

  final TransactionsHistoryScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ListenableBuilder(
          listenable: scrollController,
          builder: (context, _) {
            return ScrollToTopButton(
              visible: scrollController.showScrollToTop,
              onPressed: scrollController.scrollToTop,
            );
          },
        ),
        const CustomFloatingActionButton(view: AddTransactionView()),
      ],
    );
  }
}
