import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/constants/app_icons.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/categories/data/models/category_icon.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';

class CategoryFormHelper {
  const CategoryFormHelper._();

  static List<CategoryIcon> searchIcons(String query) {
    return query.trim().isEmpty
        ? AppIcons.icons
        : AppIcons.searchIcons(query);
  }

  static int resolveIconPageIndex(
    CategoryIcon? selectedIcon,
    int iconsPerPage,
  ) {
    if (selectedIcon == null) return 0;
    final selectedIndex = AppIcons.icons.indexOf(selectedIcon);
    return selectedIndex == -1 ? 0 : selectedIndex ~/ iconsPerPage;
  }

  static List<CategoryModel> getCategoriesByType(
    HiveService hiveService,
    CategoryType type,
  ) {
    final defaultCategories = type == CategoryType.expenses
        ? AppCategories.expenseCategories
        : AppCategories.incomeCategories;

    return [...defaultCategories, ...hiveService.getCategoriesByType(type)];
  }

  static List<CategoryModel> getSelectableExpenseCategories(
    HiveService hiveService, {
    List<String> excludedTitles = const [],
  }) {
    final allExpenses = getCategoriesByType(hiveService, CategoryType.expenses);
    if (excludedTitles.isEmpty) return allExpenses;

    final excludedSet = excludedTitles.toSet();
    return allExpenses
        .where((category) => !excludedSet.contains(category.title))
        .toList();
  }

  static CategoryType parseCategoryType(String rawType) {
    return rawType.toLowerCase() == 'expenses'
        ? CategoryType.expenses
        : CategoryType.income;
  }

  static String? validateForm({
    required String name,
    required CategoryIcon? selectedIcon,
    required Color? selectedColor,
    required String? selectedType,
  }) {
    if (name.trim().isEmpty) return 'Please enter a category name';
    if (selectedIcon == null) return 'Please select an icon';
    if (selectedColor == null) return 'Please select a color';
    if (selectedType == null) return 'Please select a type';
    return null;
  }

  static bool isNameAvailable({
    required HiveService hiveService,
    required CategoryType categoryType,
    required String name,
    dynamic excludeCategoryKey,
  }) {
    final trimmedName = name.trim().toLowerCase();
    final allCategories = getCategoriesByType(hiveService, categoryType);

    return !allCategories.any(
      (c) =>
          (excludeCategoryKey == null || c.key != excludeCategoryKey) &&
          c.title.trim().toLowerCase() == trimmedName,
    );
  }
}
