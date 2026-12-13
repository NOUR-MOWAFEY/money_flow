import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/date_formatter.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class TransactionSheetTile extends StatelessWidget {
  const TransactionSheetTile({
    super.key,
    required this.transaction,
    required this.currency,
  });

  final TransactionModel transaction;
  final String currency;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: CustomText(
        DateFormatter.ddmy(transaction.date),
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
      ),
      subtitle: CustomText(
        DateFormatter.time12h(transaction.date),
        color: context.palette.textMuted,
        style: const TextStyle(fontSize: 12),
      ),
      trailing: CustomText(
        context.formatCurrency(
          currency,
          transaction.amount.toStringAsFixed(2),
          sign: '-',
        ),
        color: AppColors.error,
        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
    );
  }
}
