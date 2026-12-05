import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/constants/app_icons.dart';

class IconResolver {
  const IconResolver._();

  static final Map<int, IconData> _byCodePoint = _buildByCodePointMap();

  static Map<int, IconData> _buildByCodePointMap() {
    final map = <int, IconData>{};

    void register(IconData icon) {
      map.putIfAbsent(icon.codePoint, () => icon);
    }

    for (final item in AppIcons.icons) {
      register(item.icon);
    }
    for (final category in AppCategories.expenseCategories) {
      register(category.icon);
    }
    for (final category in AppCategories.incomeCategories) {
      register(category.icon);
    }

    register(AppCategories.defaultCategory.icon);
    register(AppCategories.deletedCategory.icon);
    register(Icons.layers_outlined);
    register(Icons.savings_rounded);

    return Map.unmodifiable(map);
  }

  /// Resolves a stored icon [codePoint] to a compile-time constant [IconData]
  /// so Flutter's `--tree-shake-icons` remains enabled in release builds.
  static IconData resolve(
    int codePoint, {
    IconData fallback = Icons.category_rounded,
  }) {
    return _byCodePoint[codePoint] ?? fallback;
  }
}
