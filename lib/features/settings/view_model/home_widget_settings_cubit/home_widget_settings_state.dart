import 'package:flutter/foundation.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';

@immutable
class HomeWidgetSettingsState {
  const HomeWidgetSettingsState({
    required this.settings,
    required this.quickCategories,
    required this.pinnedMode,
    required this.currency,
  });

  final HomeWidgetSettings settings;
  final List<CategoryModel> quickCategories;
  final PinnedCategoriesMode pinnedMode;
  final String currency;

  HomeWidgetSettingsState copyWith({
    HomeWidgetSettings? settings,
    List<CategoryModel>? quickCategories,
    PinnedCategoriesMode? pinnedMode,
    String? currency,
  }) {
    return HomeWidgetSettingsState(
      settings: settings ?? this.settings,
      quickCategories: quickCategories ?? this.quickCategories,
      pinnedMode: pinnedMode ?? this.pinnedMode,
      currency: currency ?? this.currency,
    );
  }
}
