import 'package:money_flow/l10n/app_localizations.dart';

class CurrencyModel {
  final String code;
  final String name;
  final String nameAr;
  final String symbol;
  final String symbolAr;
  final String flag;

  const CurrencyModel({
    required this.code,
    required this.name,
    this.nameAr = '',
    required this.symbol,
    this.symbolAr = '',
    required this.flag,
  });

  /// Returns the localized currency name matching [l10n.localeName].
  String localizedName(AppLocalizations l10n) =>
      l10n.localeName == 'ar' && nameAr.isNotEmpty ? nameAr : name;

  /// Returns the Arabic currency symbol when Arabic is active, or the ISO
  /// currency code (e.g. `EGP`, `USD`) otherwise.
  String localizedSymbol(AppLocalizations l10n) {
    if (l10n.localeName == 'ar') {
      return symbolAr.isNotEmpty ? symbolAr : symbol;
    }
    return code;
  }
}
