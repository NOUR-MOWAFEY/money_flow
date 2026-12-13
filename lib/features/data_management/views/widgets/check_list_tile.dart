import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/extensions/color_extension.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';

class ChecklistTile extends StatelessWidget {
  const ChecklistTile({
    super.key,
    required this.value,
    required this.title,
    required this.onChanged,
    this.tristate = false,
    this.trailing,
    this.titleStyle,
  });

  final bool? value;
  final String title;
  final ValueChanged<bool?> onChanged;
  final bool tristate;
  final Widget? trailing;
  final TextStyle? titleStyle;

  @override
  Widget build(BuildContext context) {
    final primary = context.palette.primary;
    return CheckboxListTile(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      activeColor: primary.categoryContainerColor,
      checkColor: primary.categoryIconColor,
      value: value,
      tristate: tristate,
      onChanged: onChanged,
      title: Text(
        context.localizeDigits(title),
        style:
            titleStyle?.copyWith(color: context.palette.text) ??
            TextStyle(color: context.palette.text),
      ),
      secondary: trailing,
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
    );
  }
}
