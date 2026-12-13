import 'package:intl/intl.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';

class DateFormatter {
  static String _format(String pattern, DateTime date, String? locale) {
    final effectiveLocale = locale ?? Intl.defaultLocale;
    final raw = DateFormat(pattern, effectiveLocale).format(date);
    final isArabic = (effectiveLocale ?? currentAppLocalizations().localeName)
        .startsWith('ar');
    return formatLocalizedDigits(raw, useArabicDigits: isArabic);
  }

  static String dmy(DateTime date, {String? locale}) {
    return _format('dd-MM-yyyy', date, locale);
  }

  static String ddmy(DateTime date, {String? locale}) {
    return _format('EEE, dd-MM-yyyy', date, locale);
  }

  static String time12h(DateTime date, {String? locale}) {
    return _format('hh:mm a', date, locale);
  }

  static String fullDate(DateTime date, {String? locale}) {
    return _format('EEEE, d MMM y', date, locale);
  }

  static String get dateNow => dmy(DateTime.now());
}
