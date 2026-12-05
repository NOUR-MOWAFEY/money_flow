import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/extensions/color_extension.dart';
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
      backgroundColor: AppColors.black1,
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
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const CustomText(
              'Filter by Category',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                children: [
                  _CategorySheetTile(
                    title: 'All Categories',
                    icon: Icons.apps,
                    iconColor: Colors.white70,
                    avatarColor: AppColors.black2,
                    isSelected: selectedCategory == null,
                    onTap: () {
                      Navigator.pop(context);
                      onSelected(null);
                    },
                  ),
                  const Divider(color: Colors.white12),
                  ...categoryList.map((cat) {
                    return _CategorySheetTile(
                      title: cat.title,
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
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: avatarColor,
        child: Icon(icon, color: iconColor, size: 18),
      ),
      title: CustomText(
        title,
        color: isSelected ? AppColors.primary : Colors.white,
        style: TextStyle(
          fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          color: isSelected ? AppColors.primary : Colors.white,
        ),
      ),
      trailing: isSelected
          ? Icon(Icons.check_circle, color: AppColors.primary)
          : null,
      onTap: onTap,
    );
  }
}
