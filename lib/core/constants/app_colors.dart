import 'package:flutter/material.dart';
import 'package:money_flow/features/themes/data/theme_color_helper.dart';
import 'package:money_flow/features/themes/data/theme_presets.dart';

class AppColors {
  static const Color defaultPrimary = ThemePresets.defaultBlue;
  static Color primary = defaultPrimary;
  static Color get transparentPrimary =>
      ThemeColorHelper.transparentFor(primary);
  static const black1 = Color.fromARGB(255, 48, 48, 48);
  static const black2 = Color.fromARGB(255, 72, 72, 72);
  static const secondaryColorWithHeightOpacity = Color.fromARGB(
    255,
    238,
    236,
    226,
  );

  static const bg = Color(0xff191919);
  static Color get loadingIndicator =>
      ThemeColorHelper.loadingIndicatorFor(primary);
  static const text = Color(0xffE0E0E0);
  static const icon = Color(0xffE0E0E0);
  static const iconDark = Color.fromARGB(255, 145, 145, 145);
  static const grey = Colors.grey;
  static const divider = Color.fromARGB(95, 127, 144, 157);
  static const greyTrasparent = Color.fromARGB(170, 78, 121, 150);
  static const black = Colors.black;
  static const error = Color.fromARGB(255, 221, 60, 49);
}
