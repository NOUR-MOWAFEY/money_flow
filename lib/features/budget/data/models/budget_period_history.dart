import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/features/budget/data/models/budget_limit_item.dart';
import 'package:money_flow/features/budget/data/models/budget_period.dart';
import 'package:money_flow/l10n/app_localizations.dart';

/// Represents aggregated budget performance across all matching budgets
/// for a single historical or current period window.
class BudgetPeriodHistory {
  const BudgetPeriodHistory({
    required this.periodType,
    required this.startDate,
    required this.endDate,
    required this.label,
    required this.shortLabel,
    required this.isCurrent,
    required this.items,
  });

  final BudgetPeriod periodType;
  final DateTime startDate;
  final DateTime endDate;
  final String label;
  final String shortLabel;
  final bool isCurrent;
  final List<BudgetLimitItem> items;

  double get totalSpent =>
      items.fold<double>(0, (sum, item) => sum + item.spent);

  double get totalLimit =>
      items.fold<double>(0, (sum, item) => sum + item.limit);

  double get ratio => totalLimit > 0 ? (totalSpent / totalLimit) : 0.0;

  double get progress => ratio.clamp(0.0, 1.0);

  int get percentage => (ratio * 100).toInt();

  double get remainingAmount => totalLimit - totalSpent;

  bool get isOverBudget => totalSpent > totalLimit;

  int get overBudgetCount =>
      items.where((item) => item.spent > item.limit).length;

  int get withinBudgetCount =>
      items.where((item) => item.spent <= item.limit).length;

  Color get statusColor {
    if (ratio >= 0.85) {
      return AppColors.error;
    } else if (ratio >= 0.60) {
      return const Color(0xFFE5A93C);
    } else {
      return const Color(0xFF4E9F3D);
    }
  }

  String get statusLabel {
    if (isOverBudget) {
      return 'Over Budget';
    } else if (ratio >= 0.85) {
      return 'Near Limit';
    } else {
      return 'On Track';
    }
  }

  /// Returns a localized budget period health status label.
  String localizedStatusLabel(AppLocalizations l10n) {
    if (isOverBudget) {
      return l10n.budgetHistoryStatusOver;
    } else if (ratio >= 0.85) {
      return l10n.budgetHistoryStatusNear;
    } else {
      return l10n.budgetHistoryStatusOnTrack;
    }
  }
}
