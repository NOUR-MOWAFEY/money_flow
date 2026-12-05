import 'package:flutter/material.dart';
import 'package:money_flow/core/utils/string_utils.dart';
import 'package:money_flow/core/widgets/custom_dropdown.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';

class CategoryTypeDropdown extends StatelessWidget {
  const CategoryTypeDropdown({
    super.key,
    required this.selectedType,
    required this.onSelected,
  });

  final String? selectedType;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return CustomDropdown<CategoryType>(
      items: CategoryType.values,
      itemLabelBuilder: (type) => StringUtils.capitalizeFirstLetter(type.name),
      hintText: selectedType ?? 'Category type',
      onChanged: (newValue) {
        if (newValue != null) {
          onSelected(StringUtils.capitalizeFirstLetter(newValue.name));
        }
      },
    );
  }
}
