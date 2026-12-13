import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_text_form_field.dart';

class OnboardingNameField extends StatelessWidget {
  const OnboardingNameField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          context.l10n.onboardingYourName,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: context.palette.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        CustomTextFormFiled(
          maxLines: 1,
          textInputAction: .done,
          controller: controller,
          hintText: context.l10n.onboardingNameHint,
          icon: Icons.person_outline_rounded,
          isNormalTextField: true,
          showPrefixIcon: true,
          centerText: false,
          showCursor: true,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
