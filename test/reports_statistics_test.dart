import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:money_flow/features/reports/data/models/report_period.dart';
import 'package:money_flow/features/reports/data/reports_statistics_helper.dart';
import 'package:money_flow/features/reports/views/widgets/reports_highlights_card.dart';
import 'package:money_flow/features/reports/views/widgets/reports_summary_grid.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

void main() {
  group('ReportsStatisticsHelper', () {
    test('computes daily period metrics and period-over-period change', () {
      final now = DateTime(2026, 12, 4, 15, 30);
      final transactions = [
        // Current 7-day window: Nov 28 .. Dec 4
        TransactionModel(
          title: 'Salary',
          amount: 1400,
          date: DateTime(2026, 12, 1),
          isExpense: false,
        ),
        TransactionModel(
          title: 'Food',
          amount: 200,
          date: DateTime(2026, 12, 2),
          isExpense: true,
        ),
        TransactionModel(
          title: 'Food',
          amount: 150,
          date: DateTime(2026, 12, 4),
          isExpense: true,
        ),
        TransactionModel(
          title: 'Transport',
          amount: 350,
          date: DateTime(2026, 12, 4),
          isExpense: true,
        ),
        // Previous 7-day window: Nov 21 .. Nov 27 (total = 500)
        TransactionModel(
          title: 'Shopping',
          amount: 500,
          date: DateTime(2026, 11, 25),
          isExpense: true,
        ),
      ];

      final stats = ReportsStatisticsHelper.build(
        transactions,
        ReportPeriod.daily,
        now: now,
      );

      expect(stats.totalDays, 7);
      expect(stats.totalIncome, 1400);
      expect(stats.totalExpense, 700);
      expect(stats.netCashFlow, 700);
      expect(stats.savingsRate, closeTo(50, 0.01));
      expect(stats.averageDailySpend, closeTo(100, 0.01));
      expect(stats.spendingChangePercent, closeTo(40, 0.01));
      expect(stats.topCategoryName, 'Food');
      expect(stats.topCategoryAmount, 350);
      expect(stats.largestExpenseTitle, 'Transport');
      expect(stats.largestExpenseAmount, 350);
      expect(stats.peakDayLabel, 'Fri, 4 Dec');
      expect(stats.peakDayAmount, 500);
      expect(stats.noSpendDays, 5);
      expect(stats.expenseCount, 3);
      expect(stats.averageExpense, closeTo(700 / 3, 0.01));
    });

    test('handles empty transaction list cleanly', () {
      final stats = ReportsStatisticsHelper.build(
        const [],
        ReportPeriod.weekly,
        now: DateTime(2026, 12, 4),
      );

      expect(stats.totalIncome, 0);
      expect(stats.totalExpense, 0);
      expect(stats.netCashFlow, 0);
      expect(stats.savingsRate, isNull);
      expect(stats.spendingChangePercent, isNull);
      expect(stats.topCategoryName, isNull);
      expect(stats.peakDayLabel, isNull);
      expect(stats.largestExpenseTitle, isNull);
      expect(stats.noSpendDays, stats.totalDays);
      expect(stats.expenseCount, 0);
      expect(stats.averageExpense, 0);
    });
  });

  testWidgets('ReportsSummaryGrid and ReportsHighlightsCard render cleanly', (
    tester,
  ) async {
    final stats = ReportsStatisticsHelper.build(
      [
        TransactionModel(
          title: 'Very Long Category Name For Narrow Mobile Screen Testing',
          amount: 1234.5,
          date: DateTime(2026, 12, 4),
          isExpense: true,
        ),
        TransactionModel(
          title: 'Salary',
          amount: 5000,
          date: DateTime(2026, 12, 2),
          isExpense: false,
        ),
      ],
      ReportPeriod.daily,
      now: DateTime(2026, 12, 4),
    );

    tester.view.physicalSize = const Size(360, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                ReportsSummaryGrid(statistics: stats, currency: 'EGP'),
                const SizedBox(height: 20),
                ReportsHighlightsCard(statistics: stats, currency: 'EGP'),
              ],
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('Avg Daily Spend'), findsOneWidget);
    expect(find.text('Net Cash Flow'), findsOneWidget);
    expect(find.text('Period Highlights'), findsOneWidget);
    expect(find.text('6 / 7 days'), findsOneWidget);
  });
}
