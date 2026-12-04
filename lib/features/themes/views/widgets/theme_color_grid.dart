import 'package:flutter/material.dart';
import 'package:money_flow/features/themes/data/theme_presets.dart';
import 'package:money_flow/features/themes/views/widgets/theme_color_swatch.dart';

class ThemeColorGrid extends StatelessWidget {
  const ThemeColorGrid({
    super.key,
    required this.selectedColor,
    required this.onColorSelected,
  });

  final Color selectedColor;
  final ValueChanged<Color> onColorSelected;

  @override
  Widget build(BuildContext context) {
    final options = ThemePresets.options;
    final selectedValue = selectedColor.toARGB32();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: options.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.5,
      ),
      itemBuilder: (context, index) {
        final option = options[index];
        return ThemeColorSwatch(
          option: option,
          isSelected: option.color.toARGB32() == selectedValue,
          onTap: () => onColorSelected(option.color),
        );
      },
    );
  }
}
