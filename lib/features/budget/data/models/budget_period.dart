import 'package:hive/hive.dart';
import 'package:money_flow/l10n/app_localizations.dart';

part 'budget_period.g.dart';

@HiveType(typeId: 7)
enum BudgetPeriod {
  @HiveField(0)
  weekly('Weekly'),
  @HiveField(1)
  monthly('Monthly');

  const BudgetPeriod(this.title);
  final String title;

  String localizedTitle(AppLocalizations l10n) {
    return switch (this) {
      BudgetPeriod.weekly => l10n.budgetPeriodWeekly,
      BudgetPeriod.monthly => l10n.budgetPeriodMonthly,
    };
  }
}
