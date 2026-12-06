import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/home_widget/home_widget_models.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/pinned_categories_resolver.dart';

/// Builds a [HomeWidgetSnapshot] purely from Hive state without platform or rendering side effects.
class HomeWidgetSnapshotBuilder {
  const HomeWidgetSnapshotBuilder._();

  static HomeWidgetSnapshot build(HiveService hive) {
    final pinnedMode = hive.pinnedCategoriesStorage.getMode();
    final quickCategories = _resolveQuickCategories(
      hive: hive,
      pinnedMode: pinnedMode,
    );

    return HomeWidgetSnapshot(
      settings: hive.userStorage.getHomeWidgetSettings(),
      quickCategories: quickCategories,
      pinnedMode: pinnedMode,
      currency: hive.userStorage.currentUser?.defaultCurrency ?? 'EGP',
      primaryColorValue:
          hive.userStorage.themePrimaryColorValue ??
          AppColors.defaultPrimary.toARGB32(),
    );
  }

  static List<CategoryModel> _resolveQuickCategories({
    required HiveService hive,
    required PinnedCategoriesMode pinnedMode,
  }) {
    final allCategories = PinnedCategoriesResolver.getAllCategories(hive);

    if (pinnedMode == PinnedCategoriesMode.mostUsed) {
      final mostUsed = PinnedCategoriesResolver.computeMostUsedCategories(
        transactions: hive.getTransactions(),
        allCategories: allCategories,
      );
      if (mostUsed.isNotEmpty) return mostUsed;
    } else {
      final pinned = PinnedCategoriesResolver.resolvePinnedCategories(
        refs: hive.pinnedCategoriesStorage.getPinnedRefs(),
        allCategories: allCategories,
      );
      if (pinned.isNotEmpty) return pinned;
    }

    final fallbackMostUsed =
        PinnedCategoriesResolver.computeMostUsedCategories(
          transactions: hive.getTransactions(),
          allCategories: allCategories,
        );
    if (fallbackMostUsed.isNotEmpty) return fallbackMostUsed;

    return AppCategories.expenseCategories
        .take(PinnedCategoriesResolver.maxQuickCategories)
        .toList();
  }
}
