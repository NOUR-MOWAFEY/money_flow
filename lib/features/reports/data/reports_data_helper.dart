import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/reports/data/models/income_expense_bar_data.dart';
import 'package:money_flow/features/reports/data/models/pie_chart_item.dart';
import 'package:money_flow/features/reports/data/models/report_period.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class ReportsDataHelper {
  static String? get _locale => currentIntlLocale();

  static const _fallbackColors = [
    Color(0xFF4E9F3D),
    AppColors.defaultPrimary,
    Color(0xFFE5A93C),
    Color(0xFFE84545),
    Color(0xFF4A90D9),
    Color(0xFF8E24AA),
    Color(0xFF00ACC1),
    Color(0xFFFF6B35),
  ];

  static DateTime dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  static DateTime periodStart(ReportPeriod period, DateTime today) {
    switch (period) {
      case ReportPeriod.daily:
        return today.subtract(const Duration(days: 6));
      case ReportPeriod.weekly:
        final currentWeekStart = today.subtract(Duration(days: today.weekday - 1));
        return currentWeekStart.subtract(const Duration(days: 7 * 5));
      case ReportPeriod.monthly:
        return DateTime(today.year, today.month - 5, 1);
    }
  }

  static List<TransactionModel> filterByPeriod(
    List<TransactionModel> transactions,
    ReportPeriod period, {
    DateTime? now,
  }) {
    final today = dateOnly(now ?? DateTime.now());
    final start = periodStart(period, today);

    return transactions.where((transaction) {
      final date = dateOnly(transaction.date);
      return !date.isBefore(start) && !date.isAfter(today);
    }).toList();
  }

  static List<IncomeExpenseBarData> buildBarChartData(
    List<TransactionModel> transactions,
    ReportPeriod period,
  ) {
    final now = DateTime.now();
    final today = dateOnly(now);

    switch (period) {
      case ReportPeriod.daily:
        final days = List.generate(
          7,
          (index) => today.subtract(Duration(days: 6 - index)),
        );
        final incomes = List<double>.filled(7, 0);
        final expenses = List<double>.filled(7, 0);
        final indexByDay = <DateTime, int>{
          for (var i = 0; i < days.length; i++) days[i]: i,
        };
        for (final tx in transactions) {
          final bucket = indexByDay[dateOnly(tx.date)];
          if (bucket == null) continue;
          if (tx.isExpense) {
            expenses[bucket] += tx.amount;
          } else {
            incomes[bucket] += tx.amount;
          }
        }
        final dayFormat = DateFormat('EEE', _locale);
        return List.generate(
          7,
          (index) => IncomeExpenseBarData(
            label: dayFormat.format(days[index]),
            income: incomes[index],
            expense: expenses[index],
          ),
        );
      case ReportPeriod.weekly:
        final currentWeekStart =
            today.subtract(Duration(days: today.weekday - 1));
        final weekStarts = List.generate(
          6,
          (index) => currentWeekStart.subtract(Duration(days: (5 - index) * 7)),
        );
        final firstStart = weekStarts.first;
        final lastEnd = weekStarts.last.add(const Duration(days: 6));
        final incomes = List<double>.filled(6, 0);
        final expenses = List<double>.filled(6, 0);
        for (final tx in transactions) {
          final date = dateOnly(tx.date);
          if (date.isBefore(firstStart) || date.isAfter(lastEnd)) continue;
          for (var i = 0; i < 6; i++) {
            final start = weekStarts[i];
            final end = start.add(const Duration(days: 6));
            if (!date.isBefore(start) && !date.isAfter(end)) {
              if (tx.isExpense) {
                expenses[i] += tx.amount;
              } else {
                incomes[i] += tx.amount;
              }
              break;
            }
          }
        }
        final weekFormat = DateFormat('d/M', _locale);
        return List.generate(
          6,
          (index) => IncomeExpenseBarData(
            label: weekFormat.format(weekStarts[index]),
            income: incomes[index],
            expense: expenses[index],
          ),
        );
      case ReportPeriod.monthly:
        final months = List.generate(
          6,
          (index) => DateTime(now.year, now.month - (5 - index), 1),
        );
        final incomes = List<double>.filled(6, 0);
        final expenses = List<double>.filled(6, 0);
        final indexByMonth = <(int, int), int>{
          for (var i = 0; i < months.length; i++)
            (months[i].year, months[i].month): i,
        };
        for (final tx in transactions) {
          final bucket = indexByMonth[(tx.date.year, tx.date.month)];
          if (bucket == null) continue;
          if (tx.isExpense) {
            expenses[bucket] += tx.amount;
          } else {
            incomes[bucket] += tx.amount;
          }
        }
        final monthFormat = DateFormat('MMM', _locale);
        return List.generate(
          6,
          (index) => IncomeExpenseBarData(
            label: monthFormat.format(months[index]),
            income: incomes[index],
            expense: expenses[index],
          ),
        );
    }
  }

  static List<PieChartItem> buildPieChartData(
    List<TransactionModel> transactions,
    ReportPeriod period,
  ) {
    final today = dateOnly(DateTime.now());
    final start = periodStart(period, today);
    final totalsByCategory = <String, double>{};
    double total = 0;

    for (final transaction in transactions) {
      if (!transaction.isExpense) continue;
      final date = dateOnly(transaction.date);
      if (date.isBefore(start) || date.isAfter(today)) continue;
      totalsByCategory[transaction.title] =
          (totalsByCategory[transaction.title] ?? 0) + transaction.amount;
      total += transaction.amount;
    }

    if (totalsByCategory.isEmpty) {
      return [];
    }

    final items = totalsByCategory.entries.map((entry) {
      return PieChartItem(
        title: entry.key,
        value: total == 0 ? 0 : (entry.value / total) * 100,
        color: _colorForCategory(entry.key),
      );
    }).toList();

    items.sort((a, b) => b.value.compareTo(a.value));
    return items;
  }

  static Color _colorForCategory(String title) {
    for (final category in AppCategories.expenseCategories) {
      if (category.title == title) {
        return category.color;
      }
    }

    return _fallbackColors[title.hashCode.abs() % _fallbackColors.length];
  }
}
