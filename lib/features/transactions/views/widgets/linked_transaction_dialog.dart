import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_button.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

/// Shows an informative dialog when a user interacts with a transaction linked to an environment.
Future<void> showLinkedTransactionDialog(
  BuildContext context,
  TransactionModel transaction,
) {
  return showDialog<void>(
    context: context,
    builder: (ctx) {
      final palette = ctx.palette;
      return AlertDialog(
        backgroundColor: palette.bg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: palette.subtleBorder),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: palette.primary.withAlpha(35),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.lock_rounded,
                color: palette.primary,
                size: 32,
              ),
            ),
            const SizedBox(height: 16),
            const CustomText(
              'Environment Transaction',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            CustomText(
              'This transaction is linked to an environment ("${transaction.title}").\n\nTo preserve budget and balance consistency, it cannot be modified or deleted directly from transactions. You can manage, top up, or settle it in the Environments section.',
              style: TextStyle(
                fontSize: 13,
                color: palette.textSecondary,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 22),
            CustomButton(
              title: 'Understood',
              onTap: () => Navigator.of(ctx).pop(),
            ),
          ],
        ),
      );
    },
  );
}
