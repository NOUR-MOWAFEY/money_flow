import 'package:flutter/material.dart';
import 'package:money_flow/l10n/app_localizations.dart';

enum CategoryNetFilter {
  all('All'),
  income('Income'),
  expense('Expenses');

  const CategoryNetFilter(this.label);
  final String label;

  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      CategoryNetFilter.all => l10n.historyAll,
      CategoryNetFilter.income => l10n.historyIncome,
      CategoryNetFilter.expense => l10n.historyExpenses,
    };
  }
}

class CategoryNetItem {
  const CategoryNetItem({
    required this.title,
    required this.totalIncome,
    required this.totalExpense,
    required this.netAmount,
    required this.transactionCount,
    required this.icon,
    required this.color,
  });

  final String title;
  final double totalIncome;
  final double totalExpense;
  final double netAmount;
  final int transactionCount;
  final IconData icon;
  final Color color;

  bool get isNetIncome => netAmount >= 0;
}
