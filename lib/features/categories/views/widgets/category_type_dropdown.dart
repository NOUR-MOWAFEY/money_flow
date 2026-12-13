import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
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
    final l10n = context.l10n;
    final localizedHint = switch (selectedType?.toLowerCase()) {
      'expenses' => l10n.txExpenses,
      'income' => l10n.txIncome,
      _ => selectedType ?? l10n.catTypeHint,
    };

    return CustomDropdown<CategoryType>(
      items: CategoryType.values,
      itemLabelBuilder: (type) =>
          type == CategoryType.expenses ? l10n.txExpenses : l10n.txIncome,
      hintText: localizedHint,
      onChanged: (newValue) {
        if (newValue != null) {
          onSelected(StringUtils.capitalizeFirstLetter(newValue.name));
        }
      },
    );
  }
}
