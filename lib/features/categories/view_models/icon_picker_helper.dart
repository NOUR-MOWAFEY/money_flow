import 'package:money_flow/core/constants/app_icons.dart';
import 'package:money_flow/features/categories/data/models/category_icon.dart';

/// Pure presentation-logic helpers for the category icon picker.
class IconPickerHelper {
  const IconPickerHelper._();

  /// Returns the slice of [icons] belonging to [pageIndex].
  static List<CategoryIcon> getIconsForPage({
    required List<CategoryIcon> icons,
    required int pageIndex,
    required int iconsPerPage,
  }) {
    final startIndex = pageIndex * iconsPerPage;
    if (startIndex >= icons.length || pageIndex < 0) {
      return const [];
    }

    final endIndex = (startIndex + iconsPerPage).clamp(0, icons.length);
    return icons.sublist(startIndex, endIndex);
  }

  /// Formats the page indicator label (e.g. `1 / 6` or `0 / 0`).
  static String formatPageIndicator({
    required int currentPageIndex,
    required int totalPages,
  }) {
    if (totalPages == 0) return '0 / 0';
    return '${currentPageIndex + 1} / $totalPages';
  }

  /// Returns whether the current icon list is a filtered search subset.
  static bool isFiltered(List<CategoryIcon> icons) {
    return icons.length != AppIcons.icons.length;
  }
}
