import 'dart:ui';

import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_currencies.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/home_widget/home_widget_models.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/pinned_categories_resolver.dart';

/// Builds a [HomeWidgetSnapshot] purely from Hive state without platform or rendering side effects.
class HomeWidgetSnapshotBuilder {
  const HomeWidgetSnapshotBuilder._();

  static HomeWidgetSnapshot build(HiveService hive) {
    final l10n = localizationsForLanguage(hive.userStorage.appLanguage);
    final rawCurrency = hive.userStorage.currentUser?.defaultCurrency ?? 'EGP';
    final pinnedMode = hive.pinnedCategoriesStorage.getMode();
    final quickCategories = _resolveQuickCategories(
      hive: hive,
      pinnedMode: pinnedMode,
    );
    final rawPrimaryColor =
        hive.userStorage.themePrimaryColorValue ??
        AppColors.defaultPrimary.toARGB32();
    final palette = AppPalette.from(
      style: hive.userStorage.themeStyle,
      primaryColor: Color(rawPrimaryColor),
    );
    // Pre-composite the translucent border onto surface so Android RemoteViews
    // ImageView.setColorFilter renders an exact opaque border without alpha quirks.
    final resolvedBorder = Color.alphaBlend(
      palette.subtleBorder,
      palette.surface,
    );

    return HomeWidgetSnapshot(
      settings: hive.userStorage.getHomeWidgetSettings(),
      quickCategories: quickCategories,
      pinnedMode: pinnedMode,
      currency: rawCurrency,
      currencyLabel: AppCurrencies.localizedSymbolByCode(rawCurrency, l10n),
      localeCode: l10n.localeName,
      l10n: l10n,
      primaryColorValue: palette.primary.toARGB32(),
      surfaceColorValue: palette.surface.toARGB32(),
      surfaceElevatedColorValue: palette.surfaceElevated.toARGB32(),
      borderColorValue: resolvedBorder.toARGB32(),
      textColorValue: palette.text.toARGB32(),
      onPrimaryColorValue: palette.onPrimary.toARGB32(),
      isDark: palette.isDark,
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
