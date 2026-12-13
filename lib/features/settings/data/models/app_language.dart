import 'package:flutter/material.dart';
import 'package:money_flow/l10n/app_localizations.dart';

/// Supported language preferences for the application.
enum AppLanguage {
  system(storageCode: 'system', locale: null),
  english(storageCode: 'en', locale: Locale('en')),
  arabic(storageCode: 'ar', locale: Locale('ar'));

  const AppLanguage({required this.storageCode, required this.locale});

  final String storageCode;
  final Locale? locale;

  static AppLanguage fromStorage(String? code) {
    if (code == null) return AppLanguage.system;
    for (final language in AppLanguage.values) {
      if (language.storageCode == code) return language;
    }
    return AppLanguage.system;
  }

  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      AppLanguage.system => l10n.languageSystem,
      AppLanguage.english => l10n.languageEnglish,
      AppLanguage.arabic => l10n.languageArabic,
    };
  }

  String localizedSubtitle(AppLocalizations l10n) {
    return switch (this) {
      AppLanguage.system => l10n.languageSubtitleSystem,
      AppLanguage.english => l10n.languageSubtitleEnglish,
      AppLanguage.arabic => l10n.languageSubtitleArabic,
    };
  }
}
