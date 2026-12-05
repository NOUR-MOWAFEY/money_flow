import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_color_picker_dialog.dart';
import 'package:money_flow/features/themes/views/widgets/theme_color_picker_footer.dart';

class ThemeColorPickerDialog extends StatelessWidget {
  const ThemeColorPickerDialog({super.key, required this.initialColor});

  final Color initialColor;

  @override
  Widget build(BuildContext context) {
    return CustomColorPickerDialog(
      title: 'Pick Custom Color',
      initialColor: initialColor,
      footerBuilder: (_, rawColor) =>
          ThemeColorPickerFooter(rawColor: rawColor),
    );
  }
}
