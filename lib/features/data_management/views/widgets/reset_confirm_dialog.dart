import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/utils/show_confirmation_dialog.dart';
import 'package:money_flow/core/widgets/animations/dialog_open_animation.dart';

class ResetConfirmDialog extends StatelessWidget {
  final int itemCount;
  final VoidCallback onConfirm;

  const ResetConfirmDialog({
    super.key,
    required this.itemCount,
    required this.onConfirm,
  });

  static Future<bool?> show(
    BuildContext context, {
    required int itemCount,
    required VoidCallback onConfirm,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return DialogOpenAnimation(
          child: ResetConfirmDialog(
            itemCount: itemCount,
            onConfirm: () {
              Navigator.pop(dialogContext, true);
              onConfirm();
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomConfirmationDialog(
      icon: Icons.warning_amber_rounded,
      title: 'Permanently Delete?',
      description:
          'Are you sure you want to delete $itemCount selected records? This will permanently erase your data from this device.',
      descriptionColor: context.palette.text.withAlpha(180),
      warningText:
          'This action cannot be undone. Consider exporting a backup first.',
      onConfirm: onConfirm,
    );
  }
}
