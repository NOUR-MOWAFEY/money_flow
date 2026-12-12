import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';

extension CategoryColorExtension on Color {
  /// Ensures the container has a visible, rich tone tailored to the active brightness.
  Color get categoryContainerColor =>
      containerColorFor(isDark: AppColors.palette.isDark);

  /// Computes the category container fill for the explicit [isDark] brightness.
  Color containerColorFor({required bool isDark}) {
    // If transparent (e.g. default/deleted fallback), keep transparent
    if (a == 0) return Colors.transparent;

    final hsl = HSLColor.fromColor(this);
    if (isDark) {
      return hsl
          .withLightness(0.17)
          .withSaturation((hsl.saturation * 0.4).clamp(0.25, 0.85))
          .toColor();
    }
    return hsl
        .withLightness(0.90)
        .withSaturation((hsl.saturation * 0.55).clamp(0.25, 0.80))
        .toColor();
  }

  /// Ensures the icon is always bright/contrasty and legible on [categoryContainerColor].
  Color get categoryIconColor =>
      iconColorFor(isDark: AppColors.palette.isDark, fallbackIcon: AppColors.icon);

  /// Computes the legible icon color for the explicit [isDark] brightness.
  Color iconColorFor({required bool isDark, Color? fallbackIcon}) {
    if (a == 0) {
      return fallbackIcon ??
          (isDark ? const Color(0xFFFFFFFF) : const Color(0xFF1A1C1E));
    }

    final hsl = HSLColor.fromColor(this);
    if (isDark) {
      // If the color is too dark, lift its lightness so it remains vibrant
      if (hsl.lightness < 0.55) {
        return hsl.withLightness(0.7).withSaturation(0.7).toColor();
      }
      return this;
    }
    // On light containers, darken overly bright colors so icons stay legible
    if (hsl.lightness > 0.45) {
      return hsl
          .withLightness(0.40)
          .withSaturation(hsl.saturation.clamp(0.45, 0.85))
          .toColor();
    }
    return this;
  }
}
