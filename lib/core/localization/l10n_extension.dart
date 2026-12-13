import 'dart:ui';

import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart' as intl;
import 'package:money_flow/core/constants/app_currencies.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/settings/data/models/app_language.dart';
import 'package:money_flow/l10n/app_localizations.dart';
import 'package:money_flow/l10n/app_localizations_en.dart';

/// Normalizes search queries across English and Arabic (casing, diacritics,
/// hamza forms, taa marbuta, and alif maqsura) for forgiving matching.
String normalizeSearchQuery(String input) {
  return input
      .trim()
      .toLowerCase()
      .replaceAll(RegExp('[\u064B-\u065F\u0670]'), '')
      .replaceAll(RegExp('[أإآٱ]'), 'ا')
      .replaceAll('ة', 'ه')
      .replaceAll('ى', 'ي');
}

/// Resolves [AppLocalizations] for a given [AppLanguage] preference without a
/// [BuildContext], falling back safely to the platform locale or English.
AppLocalizations localizationsForLanguage(AppLanguage language) {
  final rawLocale = language.locale ?? PlatformDispatcher.instance.locale;
  final candidate = Locale(rawLocale.languageCode);
  final resolvedLocale = AppLocalizations.delegate.isSupported(candidate)
      ? candidate
      : const Locale('en');
  return lookupAppLocalizations(resolvedLocale);
}

/// Resolves [AppLocalizations] without a [BuildContext] (for cubits and
/// background/storage helpers) using the stored [AppLanguage] preference or
/// platform locale, falling back safely to English if Hive is closed.
AppLocalizations currentAppLocalizations() {
  var language = AppLanguage.system;
  try {
    language = HiveService.instance.userStorage.appLanguage;
  } catch (_) {
    language = AppLanguage.system;
  }
  return localizationsForLanguage(language);
}

bool _isDigitChar(String ch) {
  final code = ch.codeUnitAt(0);
  return (code >= 0x30 && code <= 0x39) || (code >= 0x0660 && code <= 0x0669);
}

/// Converts Western ASCII digits (`0-9`) in [text] into Eastern Arabic-Indic
/// digits (`٠-٩`) and replaces numeric decimal points (`.`) with `,` when
/// [useArabicDigits] is `true`, leaving non-numeric dots (e.g. `ج.م`) intact.
String formatLocalizedDigits(String text, {bool useArabicDigits = true}) {
  if (!useArabicDigits) return text;
  const western = '0123456789';
  const eastern = '٠١٢٣٤٥٦٧٨٩';
  final buffer = StringBuffer();
  for (var i = 0; i < text.length; i++) {
    final ch = text[i];
    final digitIndex = western.indexOf(ch);
    if (digitIndex >= 0) {
      buffer.write(eastern[digitIndex]);
    } else if (ch == '.' &&
        i > 0 &&
        i + 1 < text.length &&
        _isDigitChar(text[i - 1]) &&
        _isDigitChar(text[i + 1])) {
      buffer.write(',');
    } else {
      buffer.write(ch);
    }
  }
  return buffer.toString();
}

/// Converts ASCII digits in [text] when the active localization is Arabic.
String formatDigitsForLocale(String text, [AppLocalizations? l10n]) =>
    formatLocalizedDigits(
      text,
      useArabicDigits: (l10n ?? currentAppLocalizations()).localeName == 'ar',
    );

/// Formats [amountText] with a localized currency symbol and optional [sign]
/// (`+` / `-`), placing the currency on the visual left (`$sign$amount $symbol`)
/// in Arabic RTL and before the amount (`$sign$symbol $amount`) in English.
String formatCurrencyAmount(
  String currency,
  String amountText, {
  String sign = '',
  AppLocalizations? l10n,
}) {
  final strings = l10n ?? currentAppLocalizations();
  final symbol = AppCurrencies.localizedSymbolByCode(currency, strings);
  if (strings.localeName == 'ar') {
    final localizedAmount = formatLocalizedDigits(
      amountText,
      useArabicDigits: true,
    );
    return '$sign$localizedAmount $symbol';
  }
  return '$sign$symbol $amountText';
}

/// Formats a spent/limit currency ratio with localized digits and symbol order.
String formatCurrencyRange(
  String currency,
  String firstAmount,
  String secondAmount, {
  AppLocalizations? l10n,
}) {
  final strings = l10n ?? currentAppLocalizations();
  final symbol = AppCurrencies.localizedSymbolByCode(currency, strings);
  if (strings.localeName == 'ar') {
    final first = formatLocalizedDigits(firstAmount, useArabicDigits: true);
    final second = formatLocalizedDigits(secondAmount, useArabicDigits: true);
    return '$first / $second $symbol';
  }
  return '$symbol $firstAmount / $secondAmount';
}

/// Returns the active locale code for `DateFormat` when its intl date-symbol
/// data has been initialized (e.g. inside `MaterialApp`), or `null` in bare
/// Dart unit tests so `DateFormat` uses its built-in default symbols cleanly.
String? currentIntlLocale() {
  final candidate =
      intl.Intl.defaultLocale ?? currentAppLocalizations().localeName;
  try {
    return intl.DateFormat.localeExists(candidate) ? candidate : null;
  } catch (_) {
    return null;
  }
}

/// Provides convenient access to localized strings with an English fallback
/// when widgets are pumped in isolated tests without localization delegates.
extension AppLocalizationsX on BuildContext {
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ??
      AppLocalizationsEn();

  /// Returns true when the ambient text direction is right-to-left (Arabic).
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;

  /// Returns the localized currency symbol or ISO code matching [l10n].
  String localizedCurrency(String currencyCode) =>
      AppCurrencies.localizedSymbolByCode(currencyCode, l10n);

  /// Formats [amountText] with localized currency position, symbol, and digits.
  String formatCurrency(
    String currency,
    String amountText, {
    String sign = '',
  }) => formatCurrencyAmount(currency, amountText, sign: sign, l10n: l10n);

  /// Formats a `first / second` currency ratio matching the active locale.
  String formatCurrencyRatio(
    String currency,
    String firstAmount,
    String secondAmount,
  ) => formatCurrencyRange(currency, firstAmount, secondAmount, l10n: l10n);

  /// Returns true when the active locale should render Eastern Arabic digits.
  bool get usesArabicDigits =>
      (Localizations.maybeLocaleOf(this)?.languageCode ?? l10n.localeName) ==
      'ar';

  /// Converts ASCII digits in [text] to Eastern Arabic digits when active.
  String localizeDigits(String text) =>
      formatLocalizedDigits(text, useArabicDigits: usesArabicDigits);

  /// Returns a localized display label for built-in category titles while
  /// leaving user-created custom category titles unchanged.
  String localizedCategoryTitle(String rawTitle) =>
      CategoryLocalizationHelper.localize(rawTitle, l10n);
}

/// Maps built-in category storage titles to localized display strings without
/// mutating stored Hive category keys.
abstract final class CategoryLocalizationHelper {
  static String localize(String rawTitle, AppLocalizations l10n) {
    return switch (rawTitle) {
      'Food' => l10n.catFood,
      'Transport' => l10n.catTransport,
      'Shopping' => l10n.catShopping,
      'Bills' => l10n.catBills,
      'Rent' => l10n.catRent,
      'Health' => l10n.catHealth,
      'Education' => l10n.catEducation,
      'Entertainment' => l10n.catEntertainment,
      'Travel' => l10n.catTravel,
      'Groceries' => l10n.catGroceries,
      'Subscriptions' => l10n.catSubscriptions,
      'Coffee' => l10n.catCoffee,
      'Fitness' => l10n.catFitness,
      'Beauty' => l10n.catBeauty,
      'Clothing' => l10n.catClothing,
      'Electronics' => l10n.catElectronics,
      'Fuel' => l10n.catFuel,
      'Insurance' => l10n.catInsurance,
      'Repairs' => l10n.catRepairs,
      'Pets' => l10n.catPets,
      'Kids' => l10n.catKids,
      'Books' => l10n.catBooks,
      'Charity' => l10n.catCharity,
      'Gifts' => l10n.catGifts,
      'Other' => l10n.catOther,
      'Salary' => l10n.catSalary,
      'Freelance' => l10n.catFreelance,
      'Business' => l10n.catBusiness,
      'Investment' => l10n.catInvestment,
      'Gift' => l10n.catGift,
      'Bonus' => l10n.catBonus,
      'Commission' => l10n.catCommission,
      'Side Hustle' => l10n.catSideHustle,
      'Selling' => l10n.catSelling,
      'Refund' => l10n.catRefund,
      'Deleted Category' => l10n.catDeleted,
      'Category' => l10n.catDefault,
      _ => rawTitle,
    };
  }
}
