import 'package:flutter/material.dart';

enum CategoryNetFilter {
  all('All'),
  income('Income'),
  expense('Expenses');

  const CategoryNetFilter(this.label);
  final String label;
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
