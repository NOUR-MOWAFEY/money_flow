import 'dart:ui';

import 'package:money_flow/core/constants/app_currencies.dart';
import 'package:money_flow/core/extensions/color_extension.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/pinned_categories_resolver.dart';
import 'package:money_flow/l10n/app_localizations.dart';
import 'package:money_flow/l10n/app_localizations_en.dart';

/// Computed snapshot of all data needed by the Quick Add home screen widget and preview.
class HomeWidgetSnapshot {
  const HomeWidgetSnapshot({
    required this.settings,
    required this.quickCategories,
    required this.pinnedMode,
    required this.currency,
    required this.primaryColorValue,
    this.surfaceColorValue = 0xFF303030,
    this.surfaceElevatedColorValue = 0xFF484848,
    this.borderColorValue = 0xFF454545,
    this.textColorValue = 0xFFFFFFFF,
    this.onPrimaryColorValue = 0xFFFFFFFF,
    this.isDark = true,
    this.localeCode,
    this.currencyLabel,
    this.l10n,
  });

  final HomeWidgetSettings settings;
  final List<CategoryModel> quickCategories;
  final PinnedCategoriesMode pinnedMode;
  final String currency;
  final int primaryColorValue;
  final int surfaceColorValue;
  final int surfaceElevatedColorValue;
  final int borderColorValue;
  final int textColorValue;
  final int onPrimaryColorValue;
  final bool isDark;
  final String? localeCode;
  final String? currencyLabel;
  final AppLocalizations? l10n;

  Map<String, dynamic> toPayload({List<String> iconPaths = const []}) {
    final categories = quickCategories
        .take(PinnedCategoriesResolver.maxQuickCategories)
        .toList();
    final fallbackIconColor = Color(textColorValue);
    final strings = l10n ?? AppLocalizationsEn();
    final resolvedCurrencyLabel =
        currencyLabel ?? AppCurrencies.localizedSymbolByCode(currency, strings);

    return <String, dynamic>{
      'currency': currency,
      'currencyLabel': resolvedCurrencyLabel,
      'localeCode': localeCode ?? strings.localeName,
      'openAppLabel': strings.widgetOpenAppAction,
      'addLabelTemplate': strings.widgetAddCategoryAction('{category}'),
      'addedToastTemplate': strings.widgetAddedToast('{category}', '{amount}'),
      'pinCategoriesToast': strings.widgetPinCategoriesToast,
      'selectAmountToast': strings.widgetSelectAmountToast,
      'resetSelectionDesc': strings.widgetResetSelectionDesc,
      'primaryColor': primaryColorValue,
      'surfaceColor': surfaceColorValue,
      'surfaceElevatedColor': surfaceElevatedColorValue,
      'borderColor': borderColorValue,
      'textColor': textColorValue,
      'onPrimaryColor': onPrimaryColorValue,
      'isDark': isDark,
      'amountMode': settings.amountMode.name,
      'quickAmounts': settings.normalizedAmounts,
      'categories': List<Map<String, dynamic>>.generate(categories.length, (
        index,
      ) {
        final category = categories[index];
        return <String, dynamic>{
          'title': category.title,
          'displayTitle': CategoryLocalizationHelper.localize(
            category.title,
            strings,
          ),
          'isExpense': category.categoryType == CategoryType.expenses,
          'color': category.color.toARGB32(),
          'iconColor': category.color
              .iconColorFor(isDark: isDark, fallbackIcon: fallbackIconColor)
              .toARGB32(),
          'containerColor': category.color
              .containerColorFor(isDark: isDark)
              .toARGB32(),
          if (index < iconPaths.length) 'iconPath': iconPaths[index],
        };
      }),
    };
  }
}

/// Launch payload passed when the user taps a home screen widget to open Add Transaction.
class WidgetLaunchRequest {
  const WidgetLaunchRequest({
    this.categoryTitle,
    this.isExpense,
    this.initialAmount,
  });

  final String? categoryTitle;
  final bool? isExpense;
  final double? initialAmount;

  static WidgetLaunchRequest? fromMap(Map<dynamic, dynamic>? raw) {
    if (raw == null) return null;
    final action = raw['action'] as String?;
    if (action != 'open_add_transaction') return null;

    final rawAmount = raw['initialAmount'];
    return WidgetLaunchRequest(
      categoryTitle: raw['categoryTitle'] as String?,
      isExpense: raw['isExpense'] as bool?,
      initialAmount: rawAmount is num ? rawAmount.toDouble() : null,
    );
  }
}
