import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';

class AppTheme {
  static ThemeData mainTheme({Color? primaryColor}) {
    final effectivePrimary = primaryColor ?? AppColors.defaultPrimary;

    return ThemeData(
      fontFamily: 'Poppins',
      iconTheme: const IconThemeData(color: AppColors.icon),
      colorScheme: ColorScheme.fromSeed(
        seedColor: effectivePrimary,
        brightness: Brightness.dark,
        primary: effectivePrimary,
      ),
      primaryColor: effectivePrimary,
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: effectivePrimary),
      ),
      datePickerTheme: DatePickerThemeData(
        dayBackgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return effectivePrimary;
          }
          return null;
        }),
        todayBackgroundColor: WidgetStateProperty.resolveWith<Color?>((states) {
          if (states.contains(WidgetState.selected)) {
            return effectivePrimary;
          }
          return null;
        }),
        backgroundColor: AppColors.bg,
      ),
      scaffoldBackgroundColor: AppColors.bg,
      appBarTheme: const AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: AppColors.bg,
        centerTitle: true,
        titleTextStyle: TextStyle(
          fontFamily: 'Poppins',
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: AppColors.black,
        ),
      ),
    );
  }
}
