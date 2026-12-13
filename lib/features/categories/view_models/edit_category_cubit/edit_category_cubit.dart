import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_icons.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/categories/data/models/category_icon.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/categories/view_models/category_form_helper.dart';
import 'package:money_flow/features/categories/view_models/edit_category_cubit/edit_category_state.dart';

class EditCategoryCubit extends Cubit<EditCategoryState> {
  EditCategoryCubit(this.category, this.hiveService)
    : super(EditCategoryInitial.fromCategory(category)) {
    nameController.text = category.title;
    nameController.addListener(_onNameChanged);
  }

  final CategoryModel category;
  final HiveService hiveService;
  final TextEditingController nameController = TextEditingController();

  void _onNameChanged() => setName(nameController.text);

  void setName(String name) => emit(state.copyWith(name: name));

  void searchIcons(String query) {
    emit(
      state.copyWith(
        icons: CategoryFormHelper.searchIcons(query),
        currentPageIndex: 0,
      ),
    );
  }

  void selectIcon(CategoryIcon icon) =>
      emit(state.copyWith(selectedIcon: icon));

  void resetIconPicker() {
    final pageIndex = CategoryFormHelper.resolveIconPageIndex(
      state.selectedIcon,
      EditCategoryState.iconsPerPage,
    );
    emit(state.copyWith(icons: AppIcons.icons, currentPageIndex: pageIndex));
  }

  void selectColor(Color color) => emit(state.copyWith(selectedColor: color));

  void selectType(String type) => emit(state.copyWith(selectedType: type));

  void changePage(int index) {
    if (state.currentPageIndex == index) return;
    emit(state.copyWith(currentPageIndex: index));
  }

  List<CategoryModel> getCategoriesByType(CategoryType type) =>
      CategoryFormHelper.getCategoriesByType(hiveService, type);

  bool isCategoryAvailable(CategoryType categoryType) {
    final trimmedName = state.name.trim().toLowerCase();
    if (trimmedName == category.title.trim().toLowerCase() &&
        category.categoryType == categoryType) {
      return true;
    }

    final available = CategoryFormHelper.isNameAvailable(
      hiveService: hiveService,
      categoryType: categoryType,
      name: state.name,
      excludeCategoryKey: category.key,
    );
    if (!available) {
      _emitFailure(currentAppLocalizations().catDuplicateNameError);
    }
    return available;
  }

  String? validate() => CategoryFormHelper.validateForm(
        name: state.name,
        selectedIcon: state.selectedIcon,
        selectedColor: state.selectedColor,
        selectedType: state.selectedType,
      );

  Future<void> updateCategory() async {
    if (category.isDefault) {
      _emitFailure(
        currentAppLocalizations().catDefaultModifyError,
        resetToInitial: false,
      );
      return;
    }

    final error = validate();
    if (error != null) {
      log('Validation error: $error');
      _emitFailure(error);
      return;
    }

    _emitLoading();

    try {
      final categoryType = CategoryFormHelper.parseCategoryType(
        state.selectedType!,
      );
      if (!isCategoryAvailable(categoryType)) return;

      await hiveService.updateCategory(
        category,
        title: state.name.trim(),
        icon: state.selectedIcon!.icon,
        color: state.selectedColor!,
        categoryType: categoryType,
      );

      log('Category updated: ${category.title}');
      _emitSuccess();
    } catch (e) {
      log('Failed to update category: $e');
      _emitFailure(
        currentAppLocalizations().catUpdateError,
        resetToInitial: false,
      );
    }
  }

  Future<void> deleteCategory() async {
    if (category.isDefault) {
      _emitFailure(
        currentAppLocalizations().catDefaultDeleteError,
        resetToInitial: false,
      );
      return;
    }

    _emitLoading();

    try {
      await hiveService.deleteCategory(category);
      log('Category deleted: ${category.title}');
      _emitSuccess();
    } catch (e) {
      log('Failed to delete category: $e');
      _emitFailure(
        currentAppLocalizations().catDeleteError,
        resetToInitial: false,
      );
    }
  }

  void clearError() {
    if (state is! EditCategoryFailure) return;
    _emitInitial();
  }

  void _emitInitial() => emit(
        EditCategoryInitial(
          name: state.name,
          selectedIcon: state.selectedIcon,
          selectedColor: state.selectedColor,
          selectedType: state.selectedType,
          icons: state.icons,
          currentPageIndex: state.currentPageIndex,
        ),
      );

  void _emitLoading() => emit(
        EditCategoryLoading(
          name: state.name,
          selectedIcon: state.selectedIcon,
          selectedColor: state.selectedColor,
          selectedType: state.selectedType,
          icons: state.icons,
          currentPageIndex: state.currentPageIndex,
        ),
      );

  void _emitSuccess() => emit(
        EditCategorySuccess(
          name: state.name,
          selectedIcon: state.selectedIcon,
          selectedColor: state.selectedColor,
          selectedType: state.selectedType,
          icons: state.icons,
          currentPageIndex: state.currentPageIndex,
        ),
      );

  void _emitFailure(String message, {bool resetToInitial = true}) {
    emit(
      EditCategoryFailure(
        errorMessage: message,
        name: state.name,
        selectedIcon: state.selectedIcon,
        selectedColor: state.selectedColor,
        selectedType: state.selectedType,
        icons: state.icons,
        currentPageIndex: state.currentPageIndex,
      ),
    );
    if (resetToInitial) {
      _emitInitial();
    }
  }

  @override
  Future<void> close() {
    nameController.removeListener(_onNameChanged);
    nameController.dispose();
    return super.close();
  }
}
