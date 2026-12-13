import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_dropdown.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/settings/data/models/recurring_transaction_model.dart';

class RecurringRepeatField extends StatelessWidget {
  const RecurringRepeatField({
    super.key,
    required this.selectedFrequency,
    required this.onChanged,
  });

  final RecurrenceFrequency? selectedFrequency;
  final ValueChanged<RecurrenceFrequency?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          l10n.recurringRepeatLabel,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),

        const SizedBox(height: 12),

        CustomDropdown<RecurrenceFrequency>(
          value: selectedFrequency,
          hintText:
              selectedFrequency?.localizedLabel(l10n) ??
              l10n.recurringRepeatHint,
          items: RecurrenceFrequency.values,
          itemLabelBuilder: (item) => item.localizedLabel(l10n),
          onChanged: onChanged,
        ),
      ],
    );
  }
}
