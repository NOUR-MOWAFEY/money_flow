import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_button.dart';

/// Cancel and Use action buttons for the icon picker dialog footer.
class IconPickerActionButtons extends StatelessWidget {
  const IconPickerActionButtons({
    super.key,
    required this.onCancel,
    required this.onUse,
  });

  final VoidCallback onCancel;
  final VoidCallback? onUse;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomButton(
          width: 90,
          color: context.palette.surface,
          title: 'Cancel',
          textSize: 14,
          onTap: onCancel,
        ),
        const SizedBox(width: 8),
        CustomButton(
          width: 120,
          textSize: 14,
          title: 'Use',
          onTap: onUse,
        ),
      ],
    );
  }
}
