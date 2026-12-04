import 'package:flutter/material.dart';
import 'package:money_flow/features/themes/data/theme_presets.dart';

class ThemeState {
  const ThemeState({required this.primaryColor});

  final Color primaryColor;

  bool get isDefault => ThemePresets.isDefaultColor(primaryColor);

  String get selectedLabel => ThemePresets.labelForColor(primaryColor);

  bool get isCustom => ThemePresets.findMatchingPreset(primaryColor) == null;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ThemeState &&
          primaryColor.toARGB32() == other.primaryColor.toARGB32();

  @override
  int get hashCode => primaryColor.toARGB32().hashCode;
}
