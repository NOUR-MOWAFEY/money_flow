import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/utils/text_input_formatter.dart';
import 'package:money_flow/core/widgets/custom_text_form_field.dart';

class AmountField extends StatelessWidget {
  const AmountField({
    super.key,
    required this.amountController,
    this.autofocus = false,
  });

  final TextEditingController? amountController;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final rawCurrency = HiveService.getUserModel()?.defaultCurrency ?? 'EGP';
    final currency = context.localizedCurrency(rawCurrency);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 64),
      child: CustomTextFormFiled(
        autofocus: autofocus,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        controller: amountController,
        showPrefixIcon: false,
        hintText: '$currency ${context.localizeDigits('0')}',
        border: 80,
        padding: const EdgeInsets.symmetric(vertical: 24),
        borderColor: AppColors.grey,
        formatter: [InputFormatters.maxDigitsFormatter()],
      ),
    );
  }
}
