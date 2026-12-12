import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:money_flow/core/constants/app_palette.dart';

/// Reusable boolean on/off switch with unified sizing and theme-reactive colors.
class CustomSwitch extends StatelessWidget {
  const CustomSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.disabled = false,
    this.height = 28,
    this.width = 54,
    this.toggleSize = 22,
    this.activeColor,
    this.inactiveColor,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final bool disabled;
  final double height;
  final double width;
  final double toggleSize;
  final Color? activeColor;
  final Color? inactiveColor;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return FlutterSwitch(
      height: height,
      width: width,
      toggleSize: toggleSize,
      activeColor: activeColor ?? palette.primary,
      inactiveColor: inactiveColor ?? palette.surfaceElevated,
      disabled: disabled,
      value: value,
      onToggle: onChanged,
    );
  }
}
