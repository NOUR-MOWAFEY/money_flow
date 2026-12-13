import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/utils/get_category.dart';
import 'package:money_flow/core/widgets/custom_switch.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/recurring_transaction_model.dart';
import 'package:money_flow/features/settings/view_model/recurring_transactions_cubit/recurring_transactions_cubit.dart';
import 'package:money_flow/features/settings/views/edit_recurring_transactions_view.dart';
import 'package:money_flow/features/settings/views/widgets/recurring/recurring_tile_dates.dart';
import 'package:money_flow/features/settings/views/widgets/recurring/recurring_tile_header.dart';

class RecurringTransactionTile extends StatelessWidget {
  const RecurringTransactionTile({
    super.key,
    required this.recurringTransaction,
  });

  final RecurringTransactionModel recurringTransaction;

  @override
  Widget build(BuildContext context) {
    final isExpense = recurringTransaction.type == CategoryType.expenses;
    final category = getCategory(
      recurringTransaction.categoryTitle ?? recurringTransaction.title,
      isExpense,
      HiveService.instance,
    );
    final currency = context.localizedCurrency(
      HiveService.getUserModel()?.defaultCurrency ?? 'EGP',
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EditRecurringTransactionsView(
                recurringTransaction: recurringTransaction,
              ),
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: context.palette.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: recurringTransaction.isActive
                    ? category.color.withAlpha(40)
                    : context.palette.subtleBorder,
                width: 1.5,
              ),
            ),
            child: Opacity(
              opacity: recurringTransaction.isActive ? 1 : 0.5,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RecurringTileHeader(
                    category: category,
                    recurringTransaction: recurringTransaction,
                    currency: currency,
                    isExpense: isExpense,
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      RecurringTileDates(
                        startDate: recurringTransaction.startDate,
                        endDate: recurringTransaction.endDate,
                      ),
                      const Spacer(),
                      CustomSwitch(
                        value: recurringTransaction.isActive,
                        onChanged: (_) {
                          context
                              .read<RecurringTransactionsCubit>()
                              .toggleStatus(recurringTransaction);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
