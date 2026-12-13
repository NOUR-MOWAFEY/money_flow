import 'package:money_flow/l10n/app_localizations.dart';

enum ReportPeriod {
  daily('Daily'),
  weekly('Weekly'),
  monthly('Monthly');

  const ReportPeriod(this.title);
  final String title;

  String localizedTitle(AppLocalizations l10n) {
    return switch (this) {
      ReportPeriod.daily => l10n.reportsPeriodDaily,
      ReportPeriod.weekly => l10n.reportsPeriodWeekly,
      ReportPeriod.monthly => l10n.reportsPeriodMonthly,
    };
  }
}
