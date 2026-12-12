import 'package:flutter/material.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/themes/data/theme_color_helper.dart';

/// Semantic color palette resolved from the active [AppThemeStyle] and primary color.
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.style,
    required this.brightness,
    required this.primary,
    required this.transparentPrimary,
    required this.loadingIndicator,
    required this.bg,
    required this.surface,
    required this.surfaceElevated,
    required this.text,
    required this.textSecondary,
    required this.textMuted,
    required this.textSubtle,
    required this.icon,
    required this.iconMuted,
    required this.divider,
    required this.subtleFill,
    required this.subtleBorder,
    required this.onPrimary,
  });

  final AppThemeStyle style;
  final Brightness brightness;
  final Color primary;
  final Color transparentPrimary;
  final Color loadingIndicator;
  final Color bg;
  final Color surface;
  final Color surfaceElevated;
  final Color text;
  final Color textSecondary;
  final Color textMuted;
  final Color textSubtle;
  final Color icon;
  final Color iconMuted;
  final Color divider;
  final Color subtleFill;
  final Color subtleBorder;
  final Color onPrimary;

  bool get isDark => brightness == Brightness.dark;

  /// Builds the full semantic palette for [style] and [primaryColor].
  factory AppPalette.from({
    required AppThemeStyle style,
    required Color primaryColor,
  }) {
    final normalizedPrimary = ThemeColorHelper.normalizeForTheme(
      primaryColor,
      style.brightness,
    );
    final transparentPrimary = ThemeColorHelper.transparentFor(
      normalizedPrimary,
    );
    final loadingIndicator = ThemeColorHelper.loadingIndicatorFor(
      normalizedPrimary,
      brightness: style.brightness,
    );
    final onPrimary = normalizedPrimary.computeLuminance() > 0.5
        ? const Color(0xFF16181D)
        : Colors.white;

    switch (style) {
      case AppThemeStyle.light:
        return AppPalette(
          style: style,
          brightness: Brightness.light,
          primary: normalizedPrimary,
          transparentPrimary: transparentPrimary,
          loadingIndicator: loadingIndicator,
          bg: const Color(0xFFF4F6FA),
          surface: const Color(0xFFFFFFFF),
          surfaceElevated: const Color(0xFFE9EEF5),
          text: const Color(0xFF16181D),
          textSecondary: const Color(0xFF4B5563),
          textMuted: const Color(0xFF6B7280),
          textSubtle: const Color(0xFF9CA3AF),
          icon: const Color(0xFF1F2937),
          iconMuted: const Color(0xFF6B7280),
          divider: const Color(0x1F000000),
          subtleFill: const Color(0x0A000000),
          subtleBorder: const Color(0x1A000000),
          onPrimary: onPrimary,
        );

      case AppThemeStyle.dark:
        return AppPalette(
          style: style,
          brightness: Brightness.dark,
          primary: normalizedPrimary,
          transparentPrimary: transparentPrimary,
          loadingIndicator: loadingIndicator,
          bg: const Color(0xFF191919),
          surface: const Color.fromARGB(255, 48, 48, 48),
          surfaceElevated: const Color.fromARGB(255, 72, 72, 72),
          text: const Color(0xFFE0E0E0),
          textSecondary: Colors.white70,
          textMuted: Colors.white54,
          textSubtle: Colors.white38,
          icon: const Color(0xFFE0E0E0),
          iconMuted: const Color.fromARGB(255, 145, 145, 145),
          divider: const Color.fromARGB(95, 127, 144, 157),
          subtleFill: Colors.white10,
          subtleBorder: Colors.white12,
          onPrimary: onPrimary,
        );

      case AppThemeStyle.pureDark:
        return AppPalette(
          style: style,
          brightness: Brightness.dark,
          primary: normalizedPrimary,
          transparentPrimary: transparentPrimary,
          loadingIndicator: loadingIndicator,
          bg: const Color(0xFF000000),
          surface: const Color(0xFF0E0E0E),
          surfaceElevated: const Color(0xFF1B1B1B),
          text: const Color(0xFFEAEAEA),
          textSecondary: Colors.white70,
          textMuted: Colors.white54,
          textSubtle: Colors.white38,
          icon: const Color(0xFFEAEAEA),
          iconMuted: const Color(0xFF8E8E93),
          divider: const Color(0x24FFFFFF),
          subtleFill: const Color(0x14FFFFFF),
          subtleBorder: const Color(0x22FFFFFF),
          onPrimary: onPrimary,
        );

      case AppThemeStyle.tinted:
        final tintedBg = Color.lerp(
          const Color(0xFF101318),
          normalizedPrimary,
          0.11,
        )!;
        final tintedSurface = Color.lerp(
          const Color(0xFF1B2028),
          normalizedPrimary,
          0.16,
        )!;
        final tintedElevated = Color.lerp(
          const Color(0xFF272E38),
          normalizedPrimary,
          0.22,
        )!;
        return AppPalette(
          style: style,
          brightness: Brightness.dark,
          primary: normalizedPrimary,
          transparentPrimary: transparentPrimary,
          loadingIndicator: loadingIndicator,
          bg: tintedBg,
          surface: tintedSurface,
          surfaceElevated: tintedElevated,
          text: Color.lerp(const Color(0xFFECEFF4), normalizedPrimary, 0.04)!,
          textSecondary: Color.lerp(Colors.white70, normalizedPrimary, 0.08)!,
          textMuted: Color.lerp(Colors.white54, normalizedPrimary, 0.08)!,
          textSubtle: Colors.white38,
          icon: Color.lerp(const Color(0xFFECEFF4), normalizedPrimary, 0.04)!,
          iconMuted: Color.lerp(
            const Color(0xFF94A3B8),
            normalizedPrimary,
            0.12,
          )!,
          divider: normalizedPrimary.withValues(alpha: 0.24),
          subtleFill: normalizedPrimary.withValues(alpha: 0.12),
          subtleBorder: normalizedPrimary.withValues(alpha: 0.24),
          onPrimary: onPrimary,
        );
    }
  }

  @override
  AppPalette copyWith({
    AppThemeStyle? style,
    Brightness? brightness,
    Color? primary,
    Color? transparentPrimary,
    Color? loadingIndicator,
    Color? bg,
    Color? surface,
    Color? surfaceElevated,
    Color? text,
    Color? textSecondary,
    Color? textMuted,
    Color? textSubtle,
    Color? icon,
    Color? iconMuted,
    Color? divider,
    Color? subtleFill,
    Color? subtleBorder,
    Color? onPrimary,
  }) {
    return AppPalette(
      style: style ?? this.style,
      brightness: brightness ?? this.brightness,
      primary: primary ?? this.primary,
      transparentPrimary: transparentPrimary ?? this.transparentPrimary,
      loadingIndicator: loadingIndicator ?? this.loadingIndicator,
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      text: text ?? this.text,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      textSubtle: textSubtle ?? this.textSubtle,
      icon: icon ?? this.icon,
      iconMuted: iconMuted ?? this.iconMuted,
      divider: divider ?? this.divider,
      subtleFill: subtleFill ?? this.subtleFill,
      subtleBorder: subtleBorder ?? this.subtleBorder,
      onPrimary: onPrimary ?? this.onPrimary,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      style: t < 0.5 ? style : other.style,
      brightness: t < 0.5 ? brightness : other.brightness,
      primary: Color.lerp(primary, other.primary, t)!,
      transparentPrimary: Color.lerp(
        transparentPrimary,
        other.transparentPrimary,
        t,
      )!,
      loadingIndicator: Color.lerp(
        loadingIndicator,
        other.loadingIndicator,
        t,
      )!,
      bg: Color.lerp(bg, other.bg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      text: Color.lerp(text, other.text, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textSubtle: Color.lerp(textSubtle, other.textSubtle, t)!,
      icon: Color.lerp(icon, other.icon, t)!,
      iconMuted: Color.lerp(iconMuted, other.iconMuted, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      subtleFill: Color.lerp(subtleFill, other.subtleFill, t)!,
      subtleBorder: Color.lerp(subtleBorder, other.subtleBorder, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
    );
  }
}

/// Convenient access to the active [AppPalette] from any [BuildContext].
extension AppPaletteContextExtension on BuildContext {
  AppPalette get palette {
    final ext = Theme.of(this).extension<AppPalette>();
    if (ext != null) return ext;
    final theme = Theme.of(this);
    final style = theme.brightness == Brightness.light
        ? AppThemeStyle.light
        : AppThemeStyle.dark;
    return AppPalette.from(style: style, primaryColor: theme.primaryColor);
  }
}
