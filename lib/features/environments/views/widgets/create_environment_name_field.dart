import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_text_form_field.dart';

class CreateEnvironmentNameField extends StatelessWidget {
  const CreateEnvironmentNameField({
    super.key,
    required this.controller,
  });

  static const int maxLength = 20;

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              l10n.envNameLabel,
              style: TextStyle(
                fontSize: 14,
                color: palette.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
            CustomText(
              l10n.envMaxChars(maxLength),
              style: TextStyle(
                fontSize: 12,
                color: palette.textSubtle,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        CustomTextFormFiled(
          controller: controller,
          textInputAction: .done,
          hintText: l10n.envNameHint,
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),
          isNormalTextField: true,
          showPrefixIcon: false,
          centerText: false,
          showCursor: true,
          maxLength: maxLength,
          maxLengthEnforcement: MaxLengthEnforcement.enforced,
          formatter: [
            LengthLimitingTextInputFormatter(maxLength),
          ],
          validator: (val) {
            if (val == null || val.trim().isEmpty) {
              return l10n.envEnterNameError;
            }
            if (val.trim().length > maxLength) {
              return l10n.envMaxCharsError(maxLength);
            }
            return null;
          },
        ),
      ],
    );
  }
}
