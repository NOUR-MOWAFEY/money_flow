import 'package:flutter/material.dart';
import 'package:money_flow/core/extensions/color_extension.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/recurring_transaction_model.dart';

class RecurringTileHeader extends StatelessWidget {
  const RecurringTileHeader({
    super.key,
    required this.category,
    required this.recurringTransaction,
    required this.currency,
    required this.isExpense,
  });

  final CategoryModel category;
  final RecurringTransactionModel recurringTransaction;
  final String currency;
  final bool isExpense;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final amountPrefix = isExpense ? '-' : '+';
    final amountColor = isExpense ? Colors.red : Colors.green;
    final frequencyLabel = recurringTransaction.frequency.localizedLabel(l10n);

    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: category.color.categoryContainerColor,
          ),
          child: Icon(
            category.icon,
            color: category.color.categoryIconColor,
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                context.localizedCategoryTitle(category.title),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                maxLines: 1,
              ),
              const SizedBox(height: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: category.color.withAlpha(30),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: category.color.withAlpha(60),
                    width: 0.6,
                  ),
                ),
                child: CustomText(
                  frequencyLabel,
                  color: category.color,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: category.color,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        CustomText(
          context.usesArabicDigits
              ? context.formatCurrency(
                  currency,
                  recurringTransaction.amount.toStringAsFixed(0),
                  sign: amountPrefix,
                )
              : '$amountPrefix $currency ${recurringTransaction.amount.toStringAsFixed(0)}',
          color: amountColor,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
            color: amountColor,
          ),
        ),
      ],
    );
  }
}
