import 'package:intl/intl.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/budget/data/models/budget_period.dart';

/// Calendar period window and formatting helpers for weekly/monthly budgets.
class BudgetPeriodBoundsHelper {
  static DateTime dateOnly(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// Returns the inclusive `(start, end)` bounds for the period containing [date].
  static ({DateTime start, DateTime end}) periodBoundsForDate(
    DateTime date,
    BudgetPeriod period,
  ) {
    final normalized = dateOnly(date);
    switch (period) {
      case BudgetPeriod.weekly:
        final start = DateTime(
          normalized.year,
          normalized.month,
          normalized.day - (normalized.weekday - 1),
        );
        final end = DateTime(start.year, start.month, start.day + 6);
        return (start: start, end: end);
      case BudgetPeriod.monthly:
        final start = DateTime(normalized.year, normalized.month, 1);
        final end = DateTime(normalized.year, normalized.month + 1, 0);
        return (start: start, end: end);
    }
  }

  /// Returns the bounds of the period immediately preceding [currentStart].
  static ({DateTime start, DateTime end}) previousPeriodBounds(
    DateTime currentStart,
    BudgetPeriod period,
  ) {
    switch (period) {
      case BudgetPeriod.weekly:
        final start = DateTime(
          currentStart.year,
          currentStart.month,
          currentStart.day - 7,
        );
        final end = DateTime(start.year, start.month, start.day + 6);
        return (start: start, end: end);
      case BudgetPeriod.monthly:
        final start = DateTime(currentStart.year, currentStart.month - 1, 1);
        final end = DateTime(start.year, start.month + 1, 0);
        return (start: start, end: end);
    }
  }

  /// Formats a human-readable label for a period window.
  static String formatPeriodLabel(
    DateTime start,
    DateTime end,
    BudgetPeriod period,
  ) {
    final locale = currentIntlLocale();
    switch (period) {
      case BudgetPeriod.monthly:
        return DateFormat('MMMM yyyy', locale).format(start);
      case BudgetPeriod.weekly:
        if (start.year != end.year) {
          return '${DateFormat('MMM d, yyyy', locale).format(start)} – ${DateFormat('MMM d, yyyy', locale).format(end)}';
        }
        if (start.month != end.month) {
          return '${DateFormat('MMM d', locale).format(start)} – ${DateFormat('MMM d, yyyy', locale).format(end)}';
        }
        return '${DateFormat('MMM d', locale).format(start)} – ${DateFormat('d, yyyy', locale).format(end)}';
    }
  }

  /// Formats a compact label suitable for chart axes.
  static String formatShortLabel(DateTime start, BudgetPeriod period) {
    final locale = currentIntlLocale();
    switch (period) {
      case BudgetPeriod.monthly:
        return DateFormat('MMM', locale).format(start);
      case BudgetPeriod.weekly:
        return DateFormat('d/M', locale).format(start);
    }
  }
}
