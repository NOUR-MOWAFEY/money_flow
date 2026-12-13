import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/show_confirmation_dialog.dart';
import 'package:money_flow/core/widgets/animations/dialog_open_animation.dart';
import 'package:money_flow/features/data_management/data/models/restore_mode.dart';

class RestoreConfirmDialog extends StatelessWidget {
  final RestoreMode mode;
  final int itemCount;
  final VoidCallback onConfirm;

  const RestoreConfirmDialog({
    super.key,
    required this.mode,
    required this.itemCount,
    required this.onConfirm,
  });

  static Future<bool?> show(
    BuildContext context, {
    required RestoreMode mode,
    required int itemCount,
    required VoidCallback onConfirm,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return DialogOpenAnimation(
          child: RestoreConfirmDialog(
            mode: mode,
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
    final palette = context.palette;
    final l10n = context.l10n;
    final isReplace = mode == RestoreMode.replace;
    final accentColor = isReplace ? AppColors.error : palette.primary;

    return CustomConfirmationDialog(
      icon: isReplace ? Icons.warning_amber_rounded : Icons.restore_rounded,
      iconColor: accentColor,
      title: l10n.dmConfirmRestore,
      description: isReplace
          ? l10n.dmConfirmRestoreReplaceDesc(itemCount)
          : l10n.dmConfirmRestoreMergeDesc(itemCount),
      descriptionColor: palette.text.withAlpha(180),
      warningText: isReplace ? l10n.dmCannotUndone : null,
      confirmTitle: l10n.dmRestoreNow,
      confirmColor: accentColor,
      onConfirm: onConfirm,
    );
  }
}
