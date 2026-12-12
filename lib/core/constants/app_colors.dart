import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/themes/data/theme_color_helper.dart';
import 'package:money_flow/features/themes/data/theme_presets.dart';

class AppColors {
  static const Color defaultPrimary = ThemePresets.defaultBlue;

  static AppPalette _palette = AppPalette.from(
    style: AppThemeStyle.dark,
    primaryColor: defaultPrimary,
  );

  static AppPalette get palette => _palette;

  /// Updates the global fallback palette when the active theme style or primary color changes.
  static void applyPalette(AppPalette palette) {
    _palette = palette;
    _primaryOverride = null;
  }

  static Color? _primaryOverride;
  static Color get primary => _primaryOverride ?? _palette.primary;
  static set primary(Color value) {
    _primaryOverride = value;
  }

  static Color get transparentPrimary =>
      ThemeColorHelper.transparentFor(primary);
  static Color get loadingIndicator => ThemeColorHelper.loadingIndicatorFor(
    primary,
    brightness: _palette.brightness,
  );

  static Color get black1 => _palette.surface;
  static Color get black2 => _palette.surfaceElevated;
  static const secondaryColorWithHeightOpacity = Color.fromARGB(
    255,
    238,
    236,
    226,
  );

  static Color get bg => _palette.bg;
  static Color get text => _palette.text;
  static Color get icon => _palette.icon;
  static Color get iconDark => _palette.iconMuted;
  static const grey = Colors.grey;
  static Color get divider => _palette.divider;
  static const greyTrasparent = Color.fromARGB(170, 78, 121, 150);
  static const black = Colors.black;
  static const error = Color.fromARGB(255, 158, 43, 35);
}
