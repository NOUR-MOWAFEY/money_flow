import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/extensions/color_extension.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';

class TransactionsHistoryCategorySheet extends StatelessWidget {
  const TransactionsHistoryCategorySheet({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
  });

  final List<CategoryModel> categories;
  final String? selectedCategory;
  final ValueChanged<String?> onSelected;

  static Future<void> show(
    BuildContext context, {
    required List<CategoryModel> categories,
    required String? selectedCategory,
    required ValueChanged<String?> onSelected,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: context.palette.surface,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => DraggableScrollableSheet(
        initialChildSize: 0.6,
        minChildSize: 0.4,
        maxChildSize: 0.9,
        expand: false,
        builder: (context, scrollController) =>
            TransactionsHistoryCategorySheet(
              categories: categories,
              selectedCategory: selectedCategory,
              onSelected: onSelected,
            ),
      ),
    );
  }

  List<CategoryModel> get _uniqueCategories {
    final seen = <String, CategoryModel>{};
    for (final cat in categories) {
      seen.putIfAbsent(cat.title, () => cat);
    }
    return seen.values.toList();
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final categoryList = _uniqueCategories;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: palette.subtleBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            CustomText(
              context.l10n.historyFilterByCategory,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: [
                  _CategorySheetTile(
                    title: context.l10n.historyAllCategories,
                    icon: Icons.apps,
                    iconColor: palette.textSecondary,
                    avatarColor: palette.surfaceElevated,
                    isSelected: selectedCategory == null,
                    onTap: () {
                      Navigator.pop(context);
                      onSelected(null);
                    },
                  ),
                  Divider(color: palette.divider),
                  ...categoryList.map((cat) {
                    return _CategorySheetTile(
                      title: context.localizedCategoryTitle(cat.title),
                      icon: cat.icon,
                      iconColor: cat.color.categoryIconColor,
                      avatarColor: cat.color.categoryContainerColor,
                      isSelected: selectedCategory == cat.title,
                      onTap: () {
                        Navigator.pop(context);
                        onSelected(cat.title);
                      },
                    );
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategorySheetTile extends StatelessWidget {
  const _CategorySheetTile({
    required this.title,
    required this.icon,
    required this.iconColor,
    required this.avatarColor,
    required this.isSelected,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final Color iconColor;
  final Color avatarColor;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final titleColor = isSelected ? palette.primary : palette.text;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: avatarColor,
        child: Icon(icon, color: iconColor, size: 18),
      ),
      title: CustomText(
        title,
        color: titleColor,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          color: titleColor,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle, color: palette.primary)
          : null,
      onTap: onTap,
    );
  }
}
