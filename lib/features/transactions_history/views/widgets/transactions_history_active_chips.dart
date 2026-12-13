import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/transactions_history/data/models/transaction_date_filter.dart';
import 'package:money_flow/features/transactions_history/data/models/transaction_sort_option.dart';
import 'package:money_flow/features/transactions_history/data/models/transaction_type_filter.dart';
import 'package:money_flow/features/transactions_history/view_model/transactions_history_cubit/transactions_history_cubit.dart';

class TransactionsHistoryActiveChips extends StatelessWidget {
  const TransactionsHistoryActiveChips({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TransactionsHistoryCubit, TransactionsHistoryState>(
      buildWhen: (prev, curr) {
        if (prev is! TransactionsHistorySuccess ||
            curr is! TransactionsHistorySuccess) {
          return prev.runtimeType != curr.runtimeType;
        }
        return prev.filter.searchQuery != curr.filter.searchQuery ||
            prev.filter.typeFilter != curr.filter.typeFilter ||
            prev.filter.dateFilter != curr.filter.dateFilter ||
            prev.filter.customDateRange != curr.filter.customDateRange ||
            prev.filter.categoryFilter != curr.filter.categoryFilter ||
            prev.filter.sortOption != curr.filter.sortOption;
      },
      builder: (context, state) {
        if (state is! TransactionsHistorySuccess) {
          return const SizedBox.shrink();
        }

        final filter = state.filter;
        if (!filter.isFiltered) return const SizedBox.shrink();

        final cubit = context.read<TransactionsHistoryCubit>();
        final l10n = context.l10n;

        return Padding(
          padding: const EdgeInsets.only(top: 10),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                if (filter.typeFilter != TransactionTypeFilter.all)
                  _ActiveChip(
                    label: filter.typeFilter.localizedLabel(l10n),
                    onDeleted: () =>
                        cubit.updateTypeFilter(TransactionTypeFilter.all),
                  ),
                if (filter.dateFilter != TransactionDateFilter.allTime)
                  _ActiveChip(
                    label: filter.dateFilter.localizedLabel(l10n),
                    onDeleted: () =>
                        cubit.updateDateFilter(TransactionDateFilter.allTime),
                  ),
                if (filter.categoryFilter != null)
                  _ActiveChip(
                    label: context.localizedCategoryTitle(
                      filter.categoryFilter!,
                    ),
                    onDeleted: () => cubit.updateCategoryFilter(null),
                  ),
                if (filter.sortOption != TransactionSortOption.dateDesc)
                  _ActiveChip(
                    label: filter.sortOption.localizedLabel(l10n),
                    onDeleted: () =>
                        cubit.updateSortOption(TransactionSortOption.dateDesc),
                  ),
                if (filter.searchQuery.isNotEmpty)
                  _ActiveChip(
                    label: '"${filter.searchQuery}"',
                    onDeleted: () => cubit.updateSearchQuery(''),
                  ),
                TextButton(
                  onPressed: () => cubit.resetFilters(),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: CustomText(
                    l10n.historyResetAll,
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.error,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ActiveChip extends StatelessWidget {
  const _ActiveChip({required this.label, required this.onDeleted});

  final String label;
  final VoidCallback onDeleted;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      margin: const EdgeInsetsDirectional.only(end: 6),
      padding: const EdgeInsetsDirectional.only(
        start: 10,
        end: 4,
        top: 4,
        bottom: 4,
      ),
      decoration: BoxDecoration(
        color: palette.primary.withAlpha(30),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.primary.withAlpha(80)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomText(
            label,
            style: TextStyle(fontSize: 11, color: palette.text),
          ),
          const SizedBox(width: 4),
          InkWell(
            onTap: onDeleted,
            borderRadius: BorderRadius.circular(10),
            child: Padding(
              padding: const EdgeInsets.all(2.0),
              child: Icon(
                Icons.close,
                size: 14,
                color: palette.textSecondary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
