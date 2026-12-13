import 'package:money_flow/l10n/app_localizations.dart';

enum TransactionTypeFilter {
  all('All'),
  expenses('Expenses'),
  income('Income');

  const TransactionTypeFilter(this.label);

  final String label;

  bool get isAll => this == TransactionTypeFilter.all;
  bool get isExpenses => this == TransactionTypeFilter.expenses;
  bool get isIncome => this == TransactionTypeFilter.income;

  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      TransactionTypeFilter.all => l10n.historyAll,
      TransactionTypeFilter.expenses => l10n.historyExpenses,
      TransactionTypeFilter.income => l10n.historyIncome,
    };
  }
}
