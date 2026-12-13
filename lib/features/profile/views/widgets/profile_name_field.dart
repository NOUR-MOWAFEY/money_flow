import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_text_form_field.dart';

class ProfileNameField extends StatelessWidget {
  const ProfileNameField({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          l10n.profileDisplayName,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: context.palette.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        CustomTextFormFiled(
          controller: controller,
          onChanged: onChanged,
          hintText: l10n.profileNameHint,
          icon: Icons.person_outline_rounded,
          isNormalTextField: true,
          showPrefixIcon: true,
          centerText: false,
          showCursor: true,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return l10n.profileNameEmptyError;
            }
            return null;
          },
        ),
      ],
    );
  }
}
