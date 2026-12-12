import 'package:flutter/material.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/themes/views/widgets/theme_style_card.dart';

/// Two-column grid presenting all available [AppThemeStyle] options.
class ThemeStyleGrid extends StatelessWidget {
  const ThemeStyleGrid({
    super.key,
    required this.selectedStyle,
    required this.primaryColor,
    required this.onStyleSelected,
  });

  final AppThemeStyle selectedStyle;
  final Color primaryColor;
  final ValueChanged<AppThemeStyle> onStyleSelected;

  @override
  Widget build(BuildContext context) {
    const styles = AppThemeStyle.values;

    return SliverGrid.builder(
      itemCount: styles.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.35,
      ),
      itemBuilder: (context, index) {
        final style = styles[index];
        return ThemeStyleCard(
          style: style,
          primaryColor: primaryColor,
          isSelected: style == selectedStyle,
          onTap: () => onStyleSelected(style),
        );
      },
    );
  }
}
