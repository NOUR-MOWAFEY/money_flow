import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_search_bar.dart';
import 'package:money_flow/features/transactions_history/view_model/transactions_history_cubit/transactions_history_cubit.dart';

class TransactionsHistorySearchBar extends StatefulWidget {
  const TransactionsHistorySearchBar({super.key});

  @override
  State<TransactionsHistorySearchBar> createState() =>
      _TransactionsHistorySearchBarState();
}

class _TransactionsHistorySearchBarState
    extends State<TransactionsHistorySearchBar> {
  late final TextEditingController _controller;
  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    final currentQuery = context
        .read<TransactionsHistoryCubit>()
        .currentFilter
        .searchQuery;
    _controller = TextEditingController(text: currentQuery);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _onSearchChanged(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 220), () {
      if (!mounted) return;
      context.read<TransactionsHistoryCubit>().updateSearchQuery(text);
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TransactionsHistoryCubit, TransactionsHistoryState>(
      listenWhen: (previous, current) {
        if (current is TransactionsHistorySuccess) {
          return current.filter.searchQuery != _controller.text &&
              !(_debounce?.isActive ?? false);
        }
        return false;
      },
      listener: (context, state) {
        if (state is TransactionsHistorySuccess) {
          _controller.text = state.filter.searchQuery;
        }
      },
      child: ValueListenableBuilder<TextEditingValue>(
        valueListenable: _controller,
        builder: (context, value, _) {
          return CustomSearchBar(
            hint: context.l10n.historySearchHint,
            controller: _controller,
            onChanged: _onSearchChanged,
            prefixIconPadding: const EdgeInsetsDirectional.only(start: 12),
            suffixIcon: value.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear, size: 18),
                    onPressed: () {
                      _debounce?.cancel();
                      _controller.clear();
                      context
                          .read<TransactionsHistoryCubit>()
                          .updateSearchQuery('');
                    },
                  )
                : null,
            filled: true,
            fillColor: context.palette.surface,
            borderRadius: 16,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
          );
        },
      ),
    );
  }
}
