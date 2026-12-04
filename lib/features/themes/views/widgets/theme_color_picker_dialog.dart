import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/categories/views/widgets/custom_color_picker.dart';
import 'package:money_flow/features/themes/views/widgets/theme_color_picker_footer.dart';

class ThemeColorPickerDialog extends StatefulWidget {
  const ThemeColorPickerDialog({super.key, required this.initialColor});

  final Color initialColor;

  @override
  State<ThemeColorPickerDialog> createState() => _ThemeColorPickerDialogState();
}

class _ThemeColorPickerDialogState extends State<ThemeColorPickerDialog> {
  late final ValueNotifier<Color> _tempColor;

  @override
  void initState() {
    super.initState();
    _tempColor = ValueNotifier<Color>(widget.initialColor);
  }

  @override
  void dispose() {
    _tempColor.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.bg,
      insetPadding: const EdgeInsets.symmetric(horizontal: 12),
      title: const CustomText('Pick Custom Color'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomColorPicker(
              selectedColor: _tempColor.value,
              onColorChanged: (color) => _tempColor.value = color,
            ),
            const SizedBox(height: 16),
            ValueListenableBuilder<Color>(
              valueListenable: _tempColor,
              builder: (_, rawColor, _) =>
                  ThemeColorPickerFooter(rawColor: rawColor),
            ),
          ],
        ),
      ),
    );
  }
}
