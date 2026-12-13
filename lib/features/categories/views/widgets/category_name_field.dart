import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/text_input_formatter.dart';
import 'package:money_flow/core/utils/validator.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_text_form_field.dart';

class CategoryNameField extends StatelessWidget {
  const CategoryNameField({
    super.key,
    required this.controller,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(context.l10n.catNameLabel),
        const SizedBox(height: 8),
        CustomTextFormFiled(
          controller: controller,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          validator: (text) =>
              Validator.categoryNameValidator(text, context.l10n),
          formatter: [InputFormatters.categoryNameInputFormatter()],
          isNormalTextField: true,
          showPrefixIcon: false,
          centerText: false,
          showCursor: true,
        ),
      ],
    );
  }
}
