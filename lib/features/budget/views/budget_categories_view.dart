import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/core/widgets/selectable_categories_grid.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';

class BudgetCategoriesView extends StatelessWidget {
  const BudgetCategoriesView({
    super.key,
    required this.onSelected,
    this.selectedCategory,
    this.excludedTitles = const [],
  });

  final ValueChanged<CategoryModel> onSelected;
  final CategoryModel? selectedCategory;
  final List<String> excludedTitles;

  @override
  Widget build(BuildContext context) {
    final hiveService = HiveService();
    final excludedSet = excludedTitles.toSet();
    final categories = [
      ...AppCategories.expenseCategories,
      ...hiveService.getExpenseCategories(),
    ].where((category) => !excludedSet.contains(category.title)).toList();

    return Scaffold(
      appBar: const CustomAppBar(title: 'Select Category'),

      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.viewPadding,
        ),
        child: SelectableCategoriesGrid(
          categories: categories,
          isSelected: (category) => selectedCategory?.title == category.title,
          onTap: onSelected,
        ),
      ),
    );
  }
}
