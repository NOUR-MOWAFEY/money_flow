import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_cubit.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_state.dart';
import 'package:money_flow/features/settings/views/widgets/pinned/most_used_categories_preview.dart';
import 'package:money_flow/features/settings/views/widgets/pinned/pinned_category_picker.dart';
import 'package:money_flow/features/settings/views/widgets/pinned/pinned_mode_section.dart';
import 'package:money_flow/features/settings/views/widgets/pinned/pinned_selected_preview.dart';

class PinnedCategoriesViewBody extends StatelessWidget {
  const PinnedCategoriesViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PinnedCategoriesCubit, PinnedCategoriesState>(
      builder: (context, state) {
        return ListView(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.viewPadding,
          ),
          children: [
            const SizedBox(height: AppDimensions.topSpace),

            PinnedModeSection(mode: state.mode),

            const SizedBox(height: AppDimensions.sectionsSpacing),

            if (state.mode == PinnedCategoriesMode.mostUsed)
              MostUsedCategoriesPreview(categories: state.mostUsedCategories)
            else ...[
              PinnedSelectedPreview(categories: state.pinnedCategories),
              const SizedBox(height: AppDimensions.sectionsSpacing),
              PinnedCategoryPicker(state: state),
            ],

            const SizedBox(height: AppDimensions.viewBottomSpace),
          ],
        );
      },
    );
  }
}
