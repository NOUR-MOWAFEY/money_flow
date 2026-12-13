import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/transactions_history/view_model/transactions_history_cubit/transactions_history_cubit.dart';
import 'package:money_flow/features/transactions_history/view_model/transactions_history_scroll_controller.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_floating_actions.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_view_body.dart';

class TransactionsHistoryView extends StatefulWidget {
  const TransactionsHistoryView({super.key, this.hiveService});

  final HiveService? hiveService;

  @override
  State<TransactionsHistoryView> createState() =>
      _TransactionsHistoryViewState();
}

class _TransactionsHistoryViewState extends State<TransactionsHistoryView> {
  late final TransactionsHistoryScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = TransactionsHistoryScrollController();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          TransactionsHistoryCubit(widget.hiveService ?? HiveService())
            ..loadTransactions(),
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          appBar: Navigator.of(context).canPop()
              ? CustomAppBar(title: context.l10n.historyTitle)
              : null,
          floatingActionButton: TransactionsHistoryFloatingActions(
            scrollController: _scrollController,
          ),
          body: SafeArea(
            child: TransactionsHistoryViewBody(
              scrollController: _scrollController.scrollController,
            ),
          ),
        ),
      ),
    );
  }
}
