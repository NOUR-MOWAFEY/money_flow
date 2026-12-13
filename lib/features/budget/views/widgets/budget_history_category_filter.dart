import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/utils/category_resolver.dart';
import 'package:money_flow/features/budget/data/models/budget_model.dart';
import 'package:money_flow/features/budget/views/widgets/history/budget_history_category_chip.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';

class BudgetHistoryCategoryFilter extends StatelessWidget {
  const BudgetHistoryCategoryFilter({
    super.key,
    required this.budgets,
    required this.selectedCategoryTitle,
    required this.onSelected,
    required this.hiveService,
  });

  final List<BudgetModel> budgets;
  final String? selectedCategoryTitle;
  final ValueChanged<String?> onSelected;
  final HiveService hiveService;

  @override
  Widget build(BuildContext context) {
    if (budgets.length <= 1) {
      return const SizedBox.shrink();
    }

    final allCategories = <CategoryModel>[
      ...AppCategories.expenseCategories,
      ...AppCategories.incomeCategories,
      ...hiveService.getCategories(),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          BudgetHistoryCategoryChip(
            label: context.l10n.historyAll,
            icon: Icons.apps_rounded,
            accentColor: context.palette.primary,
            isSelected: selectedCategoryTitle == null,
            onTap: () => onSelected(null),
          ),
          ...budgets.map((budget) {
            final category = CategoryResolver.findCategory(
              title: budget.categoryTitle,
              isExpense: true,
              allCategories: allCategories,
            );
            return Padding(
              padding: const EdgeInsetsDirectional.only(start: 8),
              child: BudgetHistoryCategoryChip(
                label: context.localizedCategoryTitle(budget.categoryTitle),
                icon: category.icon,
                accentColor: category.color,
                isSelected: selectedCategoryTitle == budget.categoryTitle,
                onTap: () => onSelected(budget.categoryTitle),
              ),
            );
          }),
        ],
      ),
    );
  }
}
