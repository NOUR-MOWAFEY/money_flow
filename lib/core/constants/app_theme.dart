import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';

class AppTheme {
  static const List<String> _fontFamilyFallback = [
    'Cairo',
    'Noto Sans Arabic',
    'Roboto',
    'sans-serif',
  ];

  /// Builds a [ThemeData] configured for the given [style] and [primaryColor].
  static ThemeData buildTheme({
    required AppThemeStyle style,
    required Color primaryColor,
  }) {
    final palette = AppPalette.from(style: style, primaryColor: primaryColor);
    AppColors.applyPalette(palette);

    return ThemeData(
      useMaterial3: true,
      fontFamily: 'Poppins',
      fontFamilyFallback: _fontFamilyFallback,
      brightness: palette.brightness,
      iconTheme: IconThemeData(color: palette.icon),
      colorScheme: ColorScheme.fromSeed(
        seedColor: palette.primary,
        brightness: palette.brightness,
        primary: palette.primary,
        onPrimary: palette.onPrimary,
        surface: palette.surface,
        onSurface: palette.text,
      ),
      primaryColor: palette.primary,
      dividerColor: palette.divider,
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: palette.primary),
      ),
      datePickerTheme: DatePickerThemeData(
        dayBackgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return palette.primary;
          }
          return null;
        }),
        todayBackgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return palette.primary;
          }
          return null;
        }),
        backgroundColor: palette.bg,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: palette.bg,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: palette.bg,
      ),
      scaffoldBackgroundColor: palette.bg,
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: palette.bg,
        foregroundColor: palette.text,
        iconTheme: IconThemeData(color: palette.icon),
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: 'Poppins',
          fontFamilyFallback: _fontFamilyFallback,
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: palette.text,
        ),
      ),
      extensions: [palette],
    );
  }

  static ThemeData mainTheme({Color? primaryColor}) {
    return buildTheme(
      style: AppThemeStyle.dark,
      primaryColor: primaryColor ?? AppColors.defaultPrimary,
    );
  }
}
