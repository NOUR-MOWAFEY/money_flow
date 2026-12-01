import 'package:money_flow/core/services/storage/pinned_categories_storage_service.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/models/pinned_category_ref.dart';

class PinnedCategoriesState {
  const PinnedCategoriesState({
    this.mode = PinnedCategoriesMode.pinned,
    this.pinnedCategories = const [],
    this.mostUsedCategories = const [],
    this.availableCategories = const [],
    this.selectedType = CategoryType.expenses,
  });

  final PinnedCategoriesMode mode;
  final List<CategoryModel> pinnedCategories;
  final List<CategoryModel> mostUsedCategories;
  final List<CategoryModel> availableCategories;
  final CategoryType selectedType;

  int get pinnedCount => pinnedCategories.length;

  int get maxPinned => PinnedCategoriesStorageService.maxPinnedCount;

  bool get isLimitReached => pinnedCount >= maxPinned;

  List<CategoryModel> get activeQuickCategories =>
      mode == PinnedCategoriesMode.mostUsed
          ? mostUsedCategories
          : pinnedCategories;

  List<CategoryModel> get categoriesForSelectedType => availableCategories
      .where((category) => category.categoryType == selectedType)
      .toList();

  bool isPinned(CategoryModel category) {
    final target = PinnedCategoryRef.fromCategory(category);
    return pinnedCategories.any(target.matches);
  }

  PinnedCategoriesState copyWith({
    PinnedCategoriesMode? mode,
    List<CategoryModel>? pinnedCategories,
    List<CategoryModel>? mostUsedCategories,
    List<CategoryModel>? availableCategories,
    CategoryType? selectedType,
  }) {
    return PinnedCategoriesState(
      mode: mode ?? this.mode,
      pinnedCategories: pinnedCategories ?? this.pinnedCategories,
      mostUsedCategories: mostUsedCategories ?? this.mostUsedCategories,
      availableCategories: availableCategories ?? this.availableCategories,
      selectedType: selectedType ?? this.selectedType,
    );
  }
}
