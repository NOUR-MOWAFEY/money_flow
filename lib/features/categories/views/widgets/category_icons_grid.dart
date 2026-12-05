import 'package:flutter/material.dart';
import 'package:money_flow/features/categories/data/models/category_icon.dart';
import 'package:money_flow/features/categories/views/widgets/icon_picker_layout.dart';
import 'package:money_flow/features/categories/views/widgets/pick_icon_item.dart';

/// Pure 3x3 grid displaying a single page of category icons.
class CategoryIconsGrid extends StatelessWidget {
  const CategoryIconsGrid({
    super.key,
    required this.icons,
    required this.selectedIcon,
    required this.tileMetrics,
    required this.onIconSelected,
  });

  final List<CategoryIcon> icons;
  final CategoryIcon? selectedIcon;
  final IconTileMetrics tileMetrics;
  final ValueChanged<CategoryIcon> onIconSelected;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: IconPickerLayout.iconsPerPage,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: IconPickerLayout.crossAxisCount,
        mainAxisSpacing: IconPickerLayout.spacing,
        crossAxisSpacing: IconPickerLayout.spacing,
        childAspectRatio: IconPickerLayout.childAspectRatio,
      ),
      itemBuilder: (context, index) {
        if (index >= icons.length) {
          return const SizedBox.shrink();
        }

        final icon = icons[index];
        return PickIconItem(
          item: icon,
          isSelected: selectedIcon?.name == icon.name,
          metrics: tileMetrics,
          onTap: () => onIconSelected(icon),
        );
      },
    );
  }
}
