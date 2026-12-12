import 'package:flutter/material.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/themes/data/theme_presets.dart';

class ThemeState {
  const ThemeState({
    required this.primaryColor,
    this.style = AppThemeStyle.dark,
  });

  final Color primaryColor;
  final AppThemeStyle style;

  bool get isDefault =>
      style == AppThemeStyle.dark && ThemePresets.isDefaultColor(primaryColor);

  String get selectedLabel => ThemePresets.labelForColor(primaryColor);

  String get styleLabel => style.label;

  String get settingsSubtitle => '${style.label} · $selectedLabel';

  bool get isCustom => ThemePresets.findMatchingPreset(primaryColor) == null;

  ThemeState copyWith({Color? primaryColor, AppThemeStyle? style}) {
    return ThemeState(
      primaryColor: primaryColor ?? this.primaryColor,
      style: style ?? this.style,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ThemeState &&
          style == other.style &&
          primaryColor.toARGB32() == other.primaryColor.toARGB32();

  @override
  int get hashCode => Object.hash(style, primaryColor.toARGB32());
}
