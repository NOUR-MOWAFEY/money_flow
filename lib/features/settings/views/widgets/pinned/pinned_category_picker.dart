import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_toggle_switch.dart';
import 'package:money_flow/core/widgets/selectable_category_item.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_cubit.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_state.dart';

class PinnedCategoryPicker extends StatelessWidget {
  const PinnedCategoryPicker({super.key, required this.state});

  final PinnedCategoriesState state;

  @override
  Widget build(BuildContext context) {
    final categories = state.categoriesForSelectedType;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          context.l10n.pinnedChooseCategories,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        CustomToggleSwitch<CategoryType>(
          current: state.selectedType,
          values: CategoryType.values,
          onChanged: (type) {
            context.read<PinnedCategoriesCubit>().selectType(type);
          },
        ),

        const SizedBox(height: 16),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 1,
            crossAxisCount: 3,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return GestureDetector(
              onTap: () => _handleCategoryTap(context, category),
              child: SelectableCategoryItem(
                category: category,
                isSelected: state.isPinned(category),
              ),
            );
          },
        ),
      ],
    );
  }

  Future<void> _handleCategoryTap(
    BuildContext context,
    CategoryModel category,
  ) async {
    final updated = await context
        .read<PinnedCategoriesCubit>()
        .toggleCategory(category);
    if (!updated && context.mounted) {
      ShowToastification.warning(
        context,
        context.l10n.pinnedMaxFourToast,
      );
    }
  }
}
