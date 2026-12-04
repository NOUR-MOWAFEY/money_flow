import 'package:flutter/material.dart';

/// Represents a selectable primary color preset in the Themes screen.
class ThemeColorOption {
  const ThemeColorOption({
    required this.id,
    required this.name,
    required this.color,
    this.isDefault = false,
  });

  final String id;
  final String name;
  final Color color;
  final bool isDefault;
}
