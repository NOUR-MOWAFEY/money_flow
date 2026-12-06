import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/core/utils/text_input_formatter.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_text_form_field.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';

class EditQuickAmountDialog extends StatefulWidget {
  const EditQuickAmountDialog({
    super.key,
    required this.index,
    required this.currentAmount,
    required this.currency,
  });

  final int index;
  final double currentAmount;
  final String currency;

  @override
  State<EditQuickAmountDialog> createState() => _EditQuickAmountDialogState();
}

class _EditQuickAmountDialogState extends State<EditQuickAmountDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(
      text: HomeWidgetSettings.formatChipAmount(widget.currentAmount),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.bg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: CustomText(
        'Quick Amount #${widget.index + 1}',
        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
      ),
      content: CustomTextFormFiled(
        controller: _controller,
        autofocus: true,
        showCursor: true,
        showPrefixIcon: false,
        hintText: 'Enter amount (${widget.currency})',
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        formatter: [InputFormatters.maxDigitsFormatter()],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const CustomText('Cancel', color: AppColors.grey),
        ),
        TextButton(
          onPressed: _submit,
          child: CustomText(
            'Save',
            color: Theme.of(context).primaryColor,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }

  void _submit() {
    final parsed = double.tryParse(_controller.text.trim());
    if (parsed == null || parsed <= 0) {
      ShowToastification.warning(context, 'Enter an amount greater than 0');
      return;
    }
    Navigator.of(context).pop(parsed);
  }
}
