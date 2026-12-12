import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class CustomEmptyState extends StatelessWidget {
  const CustomEmptyState({
    super.key,
    required this.icon,
    this.iconSize = 42,
    this.iconColor,
    this.iconBackgroundColor,
    this.iconContainerSize = 72,
    this.iconBorderColor,
    this.iconSpacing = 16,
    this.title,
    this.titleStyle = const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    this.titleColor,
    this.titleSpacing = 8,
    this.subtitle,
    this.subtitleStyle = const TextStyle(fontSize: 13, height: 1.4),
    this.subtitleColor,
    this.action,
    this.actionSpacing = 24,
    this.padding = const EdgeInsets.symmetric(horizontal: 32),
    this.decoration,
    this.height,
    this.wrapInCenter = true,
  });

  final IconData icon;
  final double iconSize;
  final Color? iconColor;
  final Color? iconBackgroundColor;
  final double iconContainerSize;
  final Color? iconBorderColor;
  final double iconSpacing;
  final String? title;
  final TextStyle titleStyle;
  final Color? titleColor;
  final double titleSpacing;
  final String? subtitle;
  final TextStyle subtitleStyle;
  final Color? subtitleColor;
  final Widget? action;
  final double actionSpacing;
  final EdgeInsetsGeometry padding;
  final BoxDecoration? decoration;
  final double? height;
  final bool wrapInCenter;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final effectiveIconColor = iconColor ?? palette.textMuted;
    final effectiveTitleColor = titleColor ?? palette.text;
    final effectiveSubtitleColor = subtitleColor ?? palette.textMuted;

    final Widget iconWidget = iconBackgroundColor != null
        ? Container(
            width: iconContainerSize,
            height: iconContainerSize,
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              shape: BoxShape.circle,
              border: iconBorderColor != null
                  ? Border.all(color: iconBorderColor!)
                  : null,
            ),
            child: Icon(icon, size: iconSize, color: effectiveIconColor),
          )
        : Icon(icon, size: iconSize, color: effectiveIconColor);

    final column = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        iconWidget,
        if (title != null || subtitle != null) SizedBox(height: iconSpacing),
        if (title != null)
          CustomText(
            title!,
            textAlign: TextAlign.center,
            color: effectiveTitleColor,
            style: titleStyle,
          ),
        if (title != null && subtitle != null) SizedBox(height: titleSpacing),
        if (subtitle != null)
          CustomText(
            subtitle!,
            textAlign: TextAlign.center,
            color: effectiveSubtitleColor,
            style: subtitleStyle,
          ),
        if (action != null) ...[
          SizedBox(height: actionSpacing),
          action!,
        ],
      ],
    );

    Widget content = decoration != null
        ? Container(
            width: double.infinity,
            padding: padding,
            decoration: decoration,
            child: column,
          )
        : Padding(
            padding: padding,
            child: column,
          );

    if (wrapInCenter) {
      content = Center(child: content);
    }

    if (height != null) {
      return SizedBox(height: height, child: content);
    }

    return content;
  }
}
