import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/extensions/color_extension.dart';
import 'package:money_flow/core/widgets/active_count_badge.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';

class PinnedSelectedPreview extends StatelessWidget {
  const PinnedSelectedPreview({super.key, required this.categories});

  final List<CategoryModel> categories;

  @override
  Widget build(BuildContext context) {
    return SettingsSection(
      title: 'Selected Categories',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ActiveCountBadge(
                count: categories.length,
                label: '/ 4 pinned',
                icon: Icons.push_pin_rounded,
                color: context.palette.primary,
              ),
              const Spacer(),
              if (categories.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    context
                        .read<PinnedCategoriesCubit>()
                        .clearPinnedCategories();
                  },
                  child: const CustomText(
                    'Clear all',
                    color: AppColors.error,
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 12),

          if (categories.isEmpty)
            CustomText(
              'Tap any category below to pin it (up to 4).',
              color: context.palette.textMuted,
              style: const TextStyle(fontSize: 12),
            )
          else
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: categories
                  .map((category) => _PinnedChip(category: category))
                  .toList(),
            ),
        ],
      ),
    );
  }
}

class _PinnedChip extends StatelessWidget {
  const _PinnedChip({required this.category});

  final CategoryModel category;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.read<PinnedCategoriesCubit>().toggleCategory(category),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
        decoration: BoxDecoration(
          color: category.color.categoryContainerColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: category.color.categoryIconColor,
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              category.icon,
              size: 16,
              color: category.color.categoryIconColor,
            ),
            const SizedBox(width: 6),
            CustomText(
              category.title,
              style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
            ),
            const SizedBox(width: 6),
            Icon(Icons.close_rounded, size: 14, color: context.palette.text),
          ],
        ),
      ),
    );
  }
}
