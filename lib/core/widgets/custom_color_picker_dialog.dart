import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/categories/views/widgets/custom_color_picker.dart';

class CustomColorPickerDialog extends StatefulWidget {
  const CustomColorPickerDialog({
    super.key,
    required this.title,
    required this.initialColor,
    required this.footerBuilder,
  });

  final String title;
  final Color initialColor;
  final Widget Function(BuildContext context, Color color) footerBuilder;

  @override
  State<CustomColorPickerDialog> createState() =>
      _CustomColorPickerDialogState();
}

class _CustomColorPickerDialogState extends State<CustomColorPickerDialog> {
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
      backgroundColor: context.palette.bg,
      insetPadding: const EdgeInsets.symmetric(horizontal: 12),
      title: CustomText(widget.title),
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
              builder: (context, color, _) =>
                  widget.footerBuilder(context, color),
            ),
          ],
        ),
      ),
    );
  }
}
