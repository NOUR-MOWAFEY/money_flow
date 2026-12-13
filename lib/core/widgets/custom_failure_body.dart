import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_button.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class CustomFailureBody extends StatelessWidget {
  const CustomFailureBody({
    super.key,
    required this.message,
    this.fontSize = 16,
    this.height,
    this.padding,
    this.icon,
    this.iconColor = Colors.redAccent,
    this.iconSize = 48,
    this.onRetry,
    this.retryTitle,
  });

  final String message;
  final double fontSize;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final IconData? icon;
  final Color iconColor;
  final double iconSize;
  final VoidCallback? onRetry;
  final String? retryTitle;

  @override
  Widget build(BuildContext context) {
    final textWidget = CustomText(
      message,
      style: TextStyle(fontSize: fontSize),
      textAlign: TextAlign.center,
    );

    Widget child = (icon != null || onRetry != null)
        ? Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: iconSize, color: iconColor),
                const SizedBox(height: 16),
              ],
              textWidget,
              if (onRetry != null) ...[
                const SizedBox(height: 20),
                CustomButton(
                  title: retryTitle ?? context.l10n.commonRetry,
                  width: 140,
                  onTap: onRetry,
                ),
              ],
            ],
          )
        : textWidget;

    if (padding != null) {
      child = Padding(padding: padding!, child: child);
    }

    child = Center(child: child);

    if (height != null) {
      child = SizedBox(height: height, child: child);
    }

    return child;
  }
}
