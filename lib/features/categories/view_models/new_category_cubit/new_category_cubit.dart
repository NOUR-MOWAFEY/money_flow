import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_icons.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/categories/data/models/category_icon.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/categories/view_models/category_form_helper.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_state.dart';

class NewCategoryCubit extends Cubit<NewCategoryState> {
  NewCategoryCubit(this.hiveService) : super(NewCategoryInitial.initial()) {
    nameController.addListener(_onNameChanged);
  }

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
      NewCategoryState.iconsPerPage,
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
    final available = CategoryFormHelper.isNameAvailable(
      hiveService: hiveService,
      categoryType: categoryType,
      name: state.name,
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

  Future<void> saveCategory() async {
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

      final category = CategoryModel(
        title: state.name.trim(),
        icon: state.selectedIcon!.icon,
        color: state.selectedColor!,
        categoryType: categoryType,
      );

      await hiveService.addCategory(category);
      log('Category saved: ${category.title}');

      _emitSuccess();
      reset();
    } catch (e) {
      log('Failed to save category: $e');
      _emitFailure(
        currentAppLocalizations().catSaveError,
        resetToInitial: false,
      );
    }
  }

  void clearError() {
    if (state is! NewCategoryFailure) return;
    _emitInitial();
  }

  void _emitInitial() => emit(
        NewCategoryInitial(
          name: state.name,
          selectedIcon: state.selectedIcon,
          selectedColor: state.selectedColor,
          selectedType: state.selectedType,
          icons: state.icons,
          currentPageIndex: state.currentPageIndex,
        ),
      );

  void _emitLoading() => emit(
        NewCategoryLoading(
          name: state.name,
          selectedIcon: state.selectedIcon,
          selectedColor: state.selectedColor,
          selectedType: state.selectedType,
          icons: state.icons,
          currentPageIndex: state.currentPageIndex,
        ),
      );

  void _emitSuccess() => emit(
        NewCategorySuccess(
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
      NewCategoryFailure(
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

  void reset() {
    nameController.removeListener(_onNameChanged);
    nameController.clear();
    nameController.addListener(_onNameChanged);
    emit(NewCategoryInitial.initial());
  }

  @override
  Future<void> close() {
    nameController.removeListener(_onNameChanged);
    nameController.dispose();
    return super.close();
  }
}
