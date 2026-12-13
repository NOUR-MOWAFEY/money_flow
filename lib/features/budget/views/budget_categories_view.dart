import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/core/widgets/selectable_categories_grid.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/categories/view_models/category_form_helper.dart';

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
    final categories = CategoryFormHelper.getSelectableExpenseCategories(
      HiveService.instance,
      excludedTitles: excludedTitles,
    );

    return Scaffold(
      appBar: CustomAppBar(title: context.l10n.selectCategoryTitle),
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
