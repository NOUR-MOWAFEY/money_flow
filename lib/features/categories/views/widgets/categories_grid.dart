import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/core/widgets/selectable_categories_grid.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/categories/views/edit_category_view.dart';

class CategoriesGrid extends StatelessWidget {
  const CategoriesGrid({
    super.key,
    required this.category,
    required this.categories,
  });

  final ValueNotifier<CategoryModel?> category;
  final List<CategoryModel> categories;

  @override
  Widget build(BuildContext context) {
    return SelectableCategoriesGrid(
      categories: categories,
      isSelected: (item) => category.value == item,
      onTap: (item) {
        category.value = item;
        Navigator.pop(context);
      },
      onLongPress: (selectedCategory) {
        if (selectedCategory.isDefault) {
          ShowToastification.warning(
            context,
            context.l10n.catDefaultCannotEdit,
          );
          return;
        }

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EditCategoryView(category: selectedCategory),
          ),
        );
      },
    );
  }
}
