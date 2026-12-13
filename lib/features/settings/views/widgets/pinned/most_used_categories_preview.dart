import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/extensions/color_extension.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/notice_card.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';

class MostUsedCategoriesPreview extends StatelessWidget {
  const MostUsedCategoriesPreview({super.key, required this.categories});

  final List<CategoryModel> categories;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    if (categories.isEmpty) {
      return NoticeCard(
        title: l10n.pinnedNoMostUsedTitle,
        description: l10n.pinnedNoMostUsedDesc,
      );
    }

    return SettingsSection(
      title: l10n.pinnedTopMostUsedTitle(categories.length),
      child: Column(
        children: [
          for (int i = 0; i < categories.length; i++) ...[
            _MostUsedTile(category: categories[i], rank: i + 1),
            if (i < categories.length - 1) const SizedBox(height: 10),
          ],
        ],
      ),
    );
  }
}

class _MostUsedTile extends StatelessWidget {
  const _MostUsedTile({required this.category, required this.rank});

  final CategoryModel category;
  final int rank;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final isExpense = category.categoryType == CategoryType.expenses;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: palette.surfaceElevated,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CustomText(
            '#$rank',
            color: palette.textMuted,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
          const SizedBox(width: 10),
          Icon(
            category.icon,
            color: category.color.categoryIconColor,
            size: 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: CustomText(
              context.localizedCategoryTitle(category.title),
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              maxLines: 1,
            ),
          ),
          CustomText(
            isExpense
                ? context.l10n.catTypeExpenseSingle
                : context.l10n.catTypeIncomeSingle,
            color: isExpense ? Colors.redAccent : Colors.green,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
