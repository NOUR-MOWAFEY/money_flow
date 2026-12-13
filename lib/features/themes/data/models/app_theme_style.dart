import 'package:flutter/material.dart';
import 'package:money_flow/l10n/app_localizations.dart';

/// Supported visual appearance modes for the application theme.
enum AppThemeStyle {
  light(
    id: 'light',
    label: 'Light',
    subtitle: 'Crisp bright surfaces',
    brightness: Brightness.light,
  ),
  dark(
    id: 'dark',
    label: 'Dark',
    subtitle: 'Balanced dark surfaces',
    brightness: Brightness.dark,
    isDefault: true,
  ),
  pureDark(
    id: 'pure_dark',
    label: 'Pure Dark',
    subtitle: 'True black for OLED',
    brightness: Brightness.dark,
  ),
  tinted(
    id: 'tinted',
    label: 'Tinted',
    subtitle: 'Accent-infused dark',
    brightness: Brightness.dark,
  );

  const AppThemeStyle({
    required this.id,
    required this.label,
    required this.subtitle,
    required this.brightness,
    this.isDefault = false,
  });

  final String id;
  final String label;
  final String subtitle;
  final Brightness brightness;
  final bool isDefault;

  bool get isDark => brightness == Brightness.dark;

  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      AppThemeStyle.light => l10n.themeStyleLight,
      AppThemeStyle.dark => l10n.themeStyleDark,
      AppThemeStyle.pureDark => l10n.themeStylePureDark,
      AppThemeStyle.tinted => l10n.themeStyleTinted,
    };
  }

  String localizedSubtitle(AppLocalizations l10n) {
    return switch (this) {
      AppThemeStyle.light => l10n.themeStyleLightSubtitle,
      AppThemeStyle.dark => l10n.themeStyleDarkSubtitle,
      AppThemeStyle.pureDark => l10n.themeStylePureDarkSubtitle,
      AppThemeStyle.tinted => l10n.themeStyleTintedSubtitle,
    };
  }

  static AppThemeStyle fromStorage(String? value) {
    if (value == null) return AppThemeStyle.dark;
    for (final style in AppThemeStyle.values) {
      if (style.id == value || style.name == value) {
        return style;
      }
    }
    return AppThemeStyle.dark;
  }
}
