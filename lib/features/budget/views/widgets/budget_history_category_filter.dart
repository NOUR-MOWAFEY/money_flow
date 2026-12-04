import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/utils/get_category.dart';
import 'package:money_flow/features/budget/data/models/budget_model.dart';
import 'package:money_flow/features/budget/views/widgets/history/budget_history_category_chip.dart';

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

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          BudgetHistoryCategoryChip(
            label: 'All',
            icon: Icons.apps_rounded,
            accentColor: AppColors.primary,
            isSelected: selectedCategoryTitle == null,
            onTap: () => onSelected(null),
          ),
          ...budgets.map((budget) {
            final category = getCategory(
              budget.categoryTitle,
              true,
              hiveService,
            );
            return Padding(
              padding: const EdgeInsets.only(left: 8),
              child: BudgetHistoryCategoryChip(
                label: budget.categoryTitle,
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
