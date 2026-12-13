import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/transactions/views/widgets/amount_field.dart';

class RecurringAmountField extends StatelessWidget {
  const RecurringAmountField({super.key, required this.amountController});

  final TextEditingController? amountController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          context.l10n.recurringAmountLabel,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 12),

        AmountField(amountController: amountController),
      ],
    );
  }
}
