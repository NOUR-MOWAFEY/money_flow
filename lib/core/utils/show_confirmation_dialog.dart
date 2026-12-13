import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/animations/dialog_open_animation.dart';
import 'package:money_flow/core/widgets/custom_button.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class CustomConfirmationDialog extends StatelessWidget {
  const CustomConfirmationDialog({
    super.key,
    this.title,
    required this.description,
    this.confirmTitle,
    this.cancelTitle,
    this.confirmColor = AppColors.error,
    this.cancelColor,
    this.icon = CupertinoIcons.exclamationmark_circle,
    this.iconColor = AppColors.error,
    this.descriptionColor,
    this.warningText,
    this.warningColor = AppColors.error,
    this.onConfirm,
    this.onCancel,
  });

  final String? title;
  final String description;
  final String? confirmTitle;
  final String? cancelTitle;
  final Color confirmColor;
  final Color? cancelColor;
  final IconData icon;
  final Color iconColor;
  final Color? descriptionColor;
  final String? warningText;
  final Color warningColor;
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final descriptionText = CustomText(
      description,
      textAlign: TextAlign.center,
      color: descriptionColor ?? palette.text,
      style: const TextStyle(
        fontSize: 14,
        height: 1.4,
      ),
    );

    return AlertDialog(
      backgroundColor: palette.bg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Column(
        children: [
          Icon(
            icon,
            size: 70,
            color: iconColor,
          ),
          const SizedBox(height: 8),
          CustomText(
            title ?? context.l10n.commonAreYouSure,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      content: warningText == null
          ? descriptionText
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                descriptionText,
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: warningColor.withAlpha(20),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.info_outline,
                        size: 16,
                        color: warningColor,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: CustomText(
                          warningText!,
                          color: warningColor,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        CustomButton(
          title: cancelTitle ?? context.l10n.commonCancel,
          width: 100,
          height: 42,
          color: cancelColor ?? palette.surface,
          textSize: 14,
          onTap: onCancel ?? () => Navigator.pop(context, false),
        ),
        CustomButton(
          title: confirmTitle ?? context.l10n.commonDelete,
          width: 120,
          height: 42,
          color: confirmColor,
          textSize: 14,
          onTap: onConfirm,
        ),
      ],
    );
  }
}

class ShowConfirmationDialog {
  static Future<bool?> show(
    BuildContext context, {
    String? title,
    required String description,
    String? confirmTitle,
    String? cancelTitle,
    Color confirmColor = AppColors.error,
    Color? cancelColor,
    IconData icon = CupertinoIcons.exclamationmark_circle,
    Color iconColor = AppColors.error,
    Color? descriptionColor,
    String? warningText,
    Color warningColor = AppColors.error,
    VoidCallback? onConfirm,
    VoidCallback? onCancel,
  }) {
    return showDialog<bool>(
      context: context,
      builder: (dialogCtx) => DialogOpenAnimation(
        child: CustomConfirmationDialog(
          title: title,
          description: description,
          confirmTitle: confirmTitle,
          cancelTitle: cancelTitle,
          confirmColor: confirmColor,
          cancelColor: cancelColor,
          icon: icon,
          iconColor: iconColor,
          descriptionColor: descriptionColor,
          warningText: warningText,
          warningColor: warningColor,
          onConfirm: () {
            Navigator.of(dialogCtx).pop(true);
            onConfirm?.call();
          },
          onCancel: () {
            Navigator.of(dialogCtx).pop(false);
            onCancel?.call();
          },
        ),
      ),
    );
  }

  static Future<dynamic> showConfirmationDialog(
    BuildContext context, {
    String? title,
    String? subtitle,
    void Function()? onTapYes,
    void Function()? onTapNo,
  }) {
    return show(
      context,
      title: title ?? context.l10n.commonAreYouSure,
      description: subtitle ?? context.l10n.commonProceedPrompt,
      confirmTitle: context.l10n.commonYes,
      cancelTitle: context.l10n.commonNo,
      onConfirm: onTapYes,
      onCancel: onTapNo,
    );
  }
}
