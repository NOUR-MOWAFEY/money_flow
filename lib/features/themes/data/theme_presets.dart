import 'package:flutter/material.dart';
import 'package:money_flow/features/themes/data/models/theme_color_option.dart';
import 'package:money_flow/l10n/app_localizations.dart';

/// Curated primary color presets, starting with the app's default blue.
class ThemePresets {
  static const Color defaultBlue = Color.fromARGB(255, 11, 96, 152);

  static const List<ThemeColorOption> options = [
    ThemeColorOption(
      id: 'ocean_blue',
      name: 'Ocean Blue',
      color: defaultBlue,
      isDefault: true,
    ),
    ThemeColorOption(
      id: 'royal_indigo',
      name: 'Royal Indigo',
      color: Color(0xFF4F46E5),
    ),
    ThemeColorOption(
      id: 'violet',
      name: 'Violet',
      color: Color(0xFF7C3AED),
    ),
    ThemeColorOption(
      id: 'fuchsia',
      name: 'Fuchsia',
      color: Color(0xFFC026D3),
    ),
    ThemeColorOption(
      id: 'rose',
      name: 'Rose',
      color: Color(0xFFE11D48),
    ),
    ThemeColorOption(
      id: 'crimson',
      name: 'Crimson',
      color: Color(0xFFDC2626),
    ),
    ThemeColorOption(
      id: 'sunset_orange',
      name: 'Sunset Orange',
      color: Color(0xFFEA580C),
    ),
    ThemeColorOption(
      id: 'amber',
      name: 'Amber',
      color: Color(0xFFD97706),
    ),
    ThemeColorOption(
      id: 'emerald',
      name: 'Emerald',
      color: Color(0xFF059669),
    ),
    ThemeColorOption(
      id: 'teal',
      name: 'Teal',
      color: Color(0xFF0891B2),
    ),
  ];

  static bool isDefaultColor(Color color) =>
      color.toARGB32() == defaultBlue.toARGB32();

  static ThemeColorOption? findMatchingPreset(Color color) {
    final target = color.toARGB32();
    for (final option in options) {
      if (option.color.toARGB32() == target) {
        return option;
      }
    }
    return null;
  }

  static String labelForColor(Color color) {
    final preset = findMatchingPreset(color);
    if (preset != null) {
      return preset.isDefault ? '${preset.name} (Default)' : preset.name;
    }
    return 'Custom';
  }

  static String localizedPresetName(
    ThemeColorOption option,
    AppLocalizations l10n,
  ) {
    return switch (option.id) {
      'ocean_blue' => l10n.themeColorOceanBlue,
      'royal_indigo' => l10n.themeColorRoyalIndigo,
      'violet' => l10n.themeColorViolet,
      'fuchsia' => l10n.themeColorFuchsia,
      'rose' => l10n.themeColorRose,
      'crimson' => l10n.themeColorCrimson,
      'sunset_orange' => l10n.themeColorSunsetOrange,
      'amber' => l10n.themeColorAmber,
      'emerald' => l10n.themeColorEmerald,
      'teal' => l10n.themeColorTeal,
      _ => option.name,
    };
  }

  static String localizedLabelForColor(Color color, AppLocalizations l10n) {
    final preset = findMatchingPreset(color);
    if (preset != null) {
      final name = localizedPresetName(preset, l10n);
      return preset.isDefault ? l10n.themeColorWithDefault(name) : name;
    }
    return l10n.themeColorCustom;
  }
}
