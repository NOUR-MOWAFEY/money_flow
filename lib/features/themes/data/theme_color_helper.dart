import 'package:flutter/material.dart';

/// Pure color utilities for normalizing and deriving theme primary colors.
class ThemeColorHelper {
  static const double maxPrimaryLuminance = 0.28;
  static const double maxPrimaryLightness = 0.62;

  /// Normalizes [color] for the given [brightness] so white button text and
  /// accent surfaces stay legible across light and dark themes.
  static Color normalizeForTheme(Color color, Brightness brightness) {
    return normalizeForDarkTheme(color);
  }

  /// Darkens overly bright colors so white foreground text and icons remain
  /// legible on buttons, toggles, and badges in the dark theme.
  static Color normalizeForDarkTheme(Color color) {
    final opaque = color.withAlpha(255);
    var hsl = HSLColor.fromColor(opaque);

    if (hsl.lightness > maxPrimaryLightness) {
      hsl = hsl.withLightness(maxPrimaryLightness);
    }

    var candidate = hsl.toColor();
    while (candidate.computeLuminance() > maxPrimaryLuminance &&
        hsl.lightness > 0.12) {
      hsl = hsl.withLightness((hsl.lightness - 0.03).clamp(0.12, 1.0));
      candidate = hsl.toColor();
    }

    return candidate;
  }

  static bool wasAdjustedForDarkTheme(Color raw, Color normalized) =>
      raw.withAlpha(255).toARGB32() != normalized.toARGB32();

  static Color transparentFor(Color primary) => primary.withAlpha(160);

  static Color loadingIndicatorFor(
    Color primary, {
    Brightness brightness = Brightness.dark,
  }) {
    final hsl = HSLColor.fromColor(primary);
    final delta = brightness == Brightness.light ? -0.06 : 0.08;
    return hsl
        .withLightness((hsl.lightness + delta).clamp(0.12, 0.72))
        .toColor();
  }
}
