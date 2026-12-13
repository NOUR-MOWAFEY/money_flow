import 'package:flutter/material.dart';
import 'package:money_flow/l10n/app_localizations.dart';

class CategoryIcon {
  final String name;
  final String nameAr;
  final List<String> keywordsAr;
  final IconData icon;

  const CategoryIcon({
    required this.name,
    this.nameAr = '',
    this.keywordsAr = const [],
    required this.icon,
  });

  /// Returns the localized icon label matching [l10n], falling back to [name].
  String localizedName(AppLocalizations l10n) =>
      l10n.localeName == 'ar' && nameAr.isNotEmpty ? nameAr : name;
}
