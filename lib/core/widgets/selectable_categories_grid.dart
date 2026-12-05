import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/selectable_category_item.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';

class SelectableCategoriesGrid extends StatelessWidget {
  const SelectableCategoriesGrid({
    super.key,
    required this.categories,
    required this.isSelected,
    required this.onTap,
    this.onLongPress,
    this.crossAxisCount = 3,
    this.mainAxisSpacing = 6,
    this.crossAxisSpacing = 6,
    this.childAspectRatio = 1,
  });

  final List<CategoryModel> categories;
  final bool Function(CategoryModel category) isSelected;
  final ValueChanged<CategoryModel> onTap;
  final ValueChanged<CategoryModel>? onLongPress;
  final int crossAxisCount;
  final double mainAxisSpacing;
  final double crossAxisSpacing;
  final double childAspectRatio;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisSpacing: mainAxisSpacing,
        crossAxisSpacing: crossAxisSpacing,
        childAspectRatio: childAspectRatio,
        crossAxisCount: crossAxisCount,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final item = categories[index];
        return GestureDetector(
          onTap: () => onTap(item),
          onLongPress: onLongPress != null ? () => onLongPress!(item) : null,
          child: SelectableCategoryItem(
            category: item,
            isSelected: isSelected(item),
          ),
        );
      },
    );
  }
}
