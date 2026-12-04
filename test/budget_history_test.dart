import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/budget/data/budget_history_helper.dart';
import 'package:money_flow/features/budget/data/models/budget_model.dart';
import 'package:money_flow/features/budget/data/models/budget_period.dart';
import 'package:money_flow/features/budget/view_models/budget_cubit/budget_cubit.dart';
import 'package:money_flow/features/budget/view_models/budget_history_cubit/budget_history_cubit.dart';
import 'package:money_flow/features/budget/views/widgets/budget_history_chart.dart';
import 'package:money_flow/features/budget/views/widgets/budget_history_period_card.dart';
import 'package:money_flow/features/budget/views/widgets/budget_history_summary_card.dart';
import 'package:money_flow/features/budget/views/widgets/budget_history_transactions_sheet.dart';
import 'package:money_flow/features/budget/views/widgets/budget_history_view_body.dart';
import 'package:money_flow/features/budget/views/widgets/budget_view_body.dart';
import 'package:money_flow/features/budget/views/widgets/history/budget_history_period_list.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/user_model.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class FakeBudgetHiveService implements HiveService {
  List<BudgetModel> budgets = [];
  List<TransactionModel> transactions = [];
  List<CategoryModel> categories = [];
  UserModel? user = UserModel(name: 'Test', defaultCurrency: 'USD');

  final _transactionsController = StreamController<BoxEvent>.broadcast();
  final _budgetsController = StreamController<BoxEvent>.broadcast();
  final _categoriesController = StreamController<BoxEvent>.broadcast();

  @override
  UserModel? get currentUser => user;

  @override
  List<BudgetModel> getBudgets([BudgetPeriod? period]) {
    if (period == null) return List.from(budgets);
    return budgets.where((b) => b.period == period).toList();
  }

  @override
  List<TransactionModel> getTransactions() => List.from(transactions);

  @override
  List<CategoryModel> getCategories() => List.from(categories);

  @override
  Stream<BoxEvent> watchTransactions() => _transactionsController.stream;

  @override
  Stream<BoxEvent> watchBudgets() => _budgetsController.stream;

  @override
  Stream<BoxEvent> watchCategories() => _categoriesController.stream;

  void emitTransactionChange() {
    _transactionsController.add(BoxEvent(null, null, false));
  }

  void emitBudgetChange() {
    _budgetsController.add(BoxEvent(null, null, false));
  }

  void dispose() {
    _transactionsController.close();
    _budgetsController.close();
    _categoriesController.close();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('BudgetHistoryHelper', () {
    late FakeBudgetHiveService hiveService;

    setUp(() {
      hiveService = FakeBudgetHiveService();
    });

    tearDown(() {
      hiveService.dispose();
    });

    test('periodBoundsForDate computes weekly and monthly windows accurately', () {
      // Friday, Dec 4, 2026 -> week is Mon Nov 30 to Sun Dec 6
      final dec4 = DateTime(2026, 12, 4, 18, 30);
      final weekBounds = BudgetHistoryHelper.periodBoundsForDate(
        dec4,
        BudgetPeriod.weekly,
      );
      expect(weekBounds.start, DateTime(2026, 11, 30));
      expect(weekBounds.end, DateTime(2026, 12, 6));

      final monthBounds = BudgetHistoryHelper.periodBoundsForDate(
        dec4,
        BudgetPeriod.monthly,
      );
      expect(monthBounds.start, DateTime(2026, 12, 1));
      expect(monthBounds.end, DateTime(2026, 12, 31));

      // Leap year February 2024
      final feb2024 = BudgetHistoryHelper.periodBoundsForDate(
        DateTime(2024, 2, 10),
        BudgetPeriod.monthly,
      );
      expect(feb2024.start, DateTime(2024, 2, 1));
      expect(feb2024.end, DateTime(2024, 2, 29));
    });

    test('previousPeriodBounds steps backward across year boundaries', () {
      final janStart = DateTime(2026, 1, 1);
      final prevMonth = BudgetHistoryHelper.previousPeriodBounds(
        janStart,
        BudgetPeriod.monthly,
      );
      expect(prevMonth.start, DateTime(2025, 12, 1));
      expect(prevMonth.end, DateTime(2025, 12, 31));

      final prevWeek = BudgetHistoryHelper.previousPeriodBounds(
        DateTime(2026, 1, 5),
        BudgetPeriod.weekly,
      );
      expect(prevWeek.start, DateTime(2025, 12, 29));
      expect(prevWeek.end, DateTime(2026, 1, 4));
    });

    test('formatPeriodLabel handles same-month, cross-month, and cross-year weeks', () {
      expect(
        BudgetHistoryHelper.formatPeriodLabel(
          DateTime(2026, 12, 7),
          DateTime(2026, 12, 13),
          BudgetPeriod.weekly,
        ),
        'Dec 7 – 13, 2026',
      );
      expect(
        BudgetHistoryHelper.formatPeriodLabel(
          DateTime(2026, 11, 30),
          DateTime(2026, 12, 6),
          BudgetPeriod.weekly,
        ),
        'Nov 30 – Dec 6, 2026',
      );
      expect(
        BudgetHistoryHelper.formatPeriodLabel(
          DateTime(2025, 12, 29),
          DateTime(2026, 1, 4),
          BudgetPeriod.weekly,
        ),
        'Dec 29, 2025 – Jan 4, 2026',
      );
      expect(
        BudgetHistoryHelper.formatPeriodLabel(
          DateTime(2026, 11, 1),
          DateTime(2026, 11, 30),
          BudgetPeriod.monthly,
        ),
        'November 2026',
      );
    });

    test('buildHistory builds reverse-chronological monthly history and ignores income/other periods', () {
      final now = DateTime(2026, 12, 4, 12);
      final budgets = [
        BudgetModel(
          categoryTitle: 'Food',
          limitAmount: 1000,
          period: BudgetPeriod.monthly,
        ),
        BudgetModel(
          categoryTitle: 'Transport',
          limitAmount: 500,
          period: BudgetPeriod.monthly,
        ),
        BudgetModel(
          categoryTitle: 'Coffee',
          limitAmount: 200,
          period: BudgetPeriod.weekly,
        ),
      ];

      final transactions = [
        // Dec 2026
        TransactionModel(
          title: 'Food',
          amount: 400,
          date: DateTime(2026, 12, 2),
          isExpense: true,
        ),
        // Income with same title should be ignored
        TransactionModel(
          title: 'Food',
          amount: 9999,
          date: DateTime(2026, 12, 2),
          isExpense: false,
        ),
        // Nov 2026 (Over budget on Food)
        TransactionModel(
          title: 'Food',
          amount: 1200,
          date: DateTime(2026, 11, 20),
          isExpense: true,
        ),
        TransactionModel(
          title: 'Transport',
          amount: 300,
          date: DateTime(2026, 11, 10),
          isExpense: true,
        ),
        // Oct 2026
        TransactionModel(
          title: 'Transport',
          amount: 450,
          date: DateTime(2026, 10, 15),
          isExpense: true,
        ),
      ];

      final history = BudgetHistoryHelper.buildHistory(
        budgets: budgets,
        transactions: transactions,
        hiveService: hiveService,
        period: BudgetPeriod.monthly,
        now: now,
      );

      expect(history.length, 3);

      // Newest first: Dec -> Nov -> Oct
      expect(history[0].label, 'December 2026');
      expect(history[0].isCurrent, isTrue);
      expect(history[0].totalSpent, 400);
      expect(history[0].totalLimit, 1500);
      expect(history[0].isOverBudget, isFalse);

      expect(history[1].label, 'November 2026');
      expect(history[1].isCurrent, isFalse);
      expect(history[1].totalSpent, 1500);
      expect(history[1].totalLimit, 1500);
      expect(history[1].overBudgetCount, 1); // Food 1200 > 1000
      expect(history[1].items.first.title, 'Food'); // 120% sorted first

      expect(history[2].label, 'October 2026');
      expect(history[2].totalSpent, 450);
      expect(history[2].totalLimit, 1500);
      expect(history[2].items.first.title, 'Transport'); // 90% sorted first

      final summary = BudgetHistoryHelper.buildSummary(history);
      expect(summary.totalPeriods, 3);
      expect(summary.onTrackPeriods, 3);
      expect(summary.overBudgetPeriods, 0);
      expect(summary.averageSpent, closeTo(783.33, 0.01));
      expect(summary.averageLimit, 1500);
      expect(summary.totalNetSaved, 2150);
    });

    test('buildHistory supports categoryTitle filter and weekly periods', () {
      final now = DateTime(2026, 12, 4, 12);
      final budgets = [
        BudgetModel(
          categoryTitle: 'Coffee',
          limitAmount: 100,
          period: BudgetPeriod.weekly,
        ),
        BudgetModel(
          categoryTitle: 'Snacks',
          limitAmount: 150,
          period: BudgetPeriod.weekly,
        ),
      ];

      final transactions = [
        TransactionModel(
          title: 'Coffee',
          amount: 120,
          date: DateTime(2026, 12, 3),
          isExpense: true,
        ),
        TransactionModel(
          title: 'Coffee',
          amount: 60,
          date: DateTime(2026, 11, 25),
          isExpense: true,
        ),
        TransactionModel(
          title: 'Snacks',
          amount: 50,
          date: DateTime(2026, 11, 25),
          isExpense: true,
        ),
      ];

      final history = BudgetHistoryHelper.buildHistory(
        budgets: budgets,
        transactions: transactions,
        hiveService: hiveService,
        period: BudgetPeriod.weekly,
        categoryTitle: 'Coffee',
        now: now,
      );

      expect(history.length, 2);
      expect(history[0].isCurrent, isTrue);
      expect(history[0].totalSpent, 120);
      expect(history[0].totalLimit, 100);
      expect(history[0].isOverBudget, isTrue);
      expect(history[0].statusLabel, 'Over Budget');
      expect(history[0].items.length, 1);

      expect(history[1].isCurrent, isFalse);
      expect(history[1].totalSpent, 60);
      expect(history[1].totalLimit, 100);
      expect(history[1].isOverBudget, isFalse);
      expect(history[1].statusLabel, 'On Track');

      final summary = BudgetHistoryHelper.buildSummary(history);
      expect(summary.onTrackPeriods, 1);
      expect(summary.overBudgetPeriods, 1);
      expect(summary.totalNetSaved, 20); // -20 + 40
    });

    test('transactionsForCategoryInPeriod filters and sorts newest first', () {
      final t1 = TransactionModel(
        id: '1',
        title: 'Food',
        amount: 50,
        date: DateTime(2026, 11, 5, 10),
        isExpense: true,
      );
      final t2 = TransactionModel(
        id: '2',
        title: 'Food',
        amount: 80,
        date: DateTime(2026, 11, 20, 14),
        isExpense: true,
      );
      final tOtherMonth = TransactionModel(
        id: '3',
        title: 'Food',
        amount: 99,
        date: DateTime(2026, 10, 20),
        isExpense: true,
      );
      final tOtherCategory = TransactionModel(
        id: '4',
        title: 'Coffee',
        amount: 25,
        date: DateTime(2026, 11, 15),
        isExpense: true,
      );

      final result = BudgetHistoryHelper.transactionsForCategoryInPeriod(
        transactions: [t1, t2, tOtherMonth, tOtherCategory],
        categoryTitle: 'Food',
        startDate: DateTime(2026, 11, 1),
        endDate: DateTime(2026, 11, 30),
      );

      expect(result.length, 2);
      expect(result[0].id, '2');
      expect(result[1].id, '1');
    });
  });

  group('BudgetHistoryCubit', () {
    late FakeBudgetHiveService hiveService;
    late BudgetHistoryCubit cubit;
    final fixedNow = DateTime(2026, 12, 4, 12);

    setUp(() {
      hiveService = FakeBudgetHiveService();
    });

    tearDown(() async {
      await cubit.close();
      hiveService.dispose();
    });

    test('resolves weekly default when only weekly budgets exist', () {
      hiveService.budgets = [
        BudgetModel(
          categoryTitle: 'Coffee',
          limitAmount: 150,
          period: BudgetPeriod.weekly,
        ),
      ];

      cubit = BudgetHistoryCubit(
        hiveService,
        nowProvider: () => fixedNow,
      );

      final state = cubit.state as BudgetHistorySuccess;
      expect(state.selectedPeriod, BudgetPeriod.weekly);
      expect(state.periods.length, 1);
      expect(state.currency, 'USD');
    });

    test('changePeriod resets category filter and reloads', () {
      hiveService.budgets = [
        BudgetModel(
          categoryTitle: 'Food',
          limitAmount: 1000,
          period: BudgetPeriod.monthly,
        ),
        BudgetModel(
          categoryTitle: 'Transport',
          limitAmount: 400,
          period: BudgetPeriod.monthly,
        ),
        BudgetModel(
          categoryTitle: 'Coffee',
          limitAmount: 100,
          period: BudgetPeriod.weekly,
        ),
      ];

      cubit = BudgetHistoryCubit(
        hiveService,
        nowProvider: () => fixedNow,
      );

      cubit.selectCategory('Food');
      var state = cubit.state as BudgetHistorySuccess;
      expect(state.selectedCategoryTitle, 'Food');
      expect(state.periods.first.items.length, 1);

      cubit.changePeriod(BudgetPeriod.weekly);
      state = cubit.state as BudgetHistorySuccess;
      expect(state.selectedPeriod, BudgetPeriod.weekly);
      expect(state.selectedCategoryTitle, isNull);
      expect(state.budgetsForPeriod.length, 1);
      expect(state.budgetsForPeriod.first.categoryTitle, 'Coffee');
    });

    test('reacts to transaction stream updates', () async {
      hiveService.budgets = [
        BudgetModel(
          categoryTitle: 'Food',
          limitAmount: 1000,
          period: BudgetPeriod.monthly,
        ),
      ];

      cubit = BudgetHistoryCubit(
        hiveService,
        nowProvider: () => fixedNow,
      );

      expect((cubit.state as BudgetHistorySuccess).periods.first.totalSpent, 0);

      hiveService.transactions.add(
        TransactionModel(
          title: 'Food',
          amount: 250,
          date: DateTime(2026, 12, 4),
          isExpense: true,
        ),
      );
      hiveService.emitTransactionChange();
      await Future<void>.delayed(Duration.zero);

      final updated = cubit.state as BudgetHistorySuccess;
      expect(updated.periods.first.totalSpent, 250);
    });
  });

  group('BudgetHistory UI', () {
    late FakeBudgetHiveService hiveService;

    setUp(() {
      hiveService = FakeBudgetHiveService();
    });

    tearDown(() {
      hiveService.dispose();
    });

    testWidgets('shows empty state when no budgets exist', (tester) async {
      final cubit = BudgetHistoryCubit(
        hiveService,
        nowProvider: () => DateTime(2026, 12, 4),
      );
      addTearDown(cubit.close);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BlocProvider.value(
              value: cubit,
              child: const BudgetHistoryViewBody(),
            ),
          ),
        ),
      );

      expect(
        find.textContaining('No budgets yet.'),
        findsOneWidget,
      );
    });

    testWidgets('renders summary, chart, filter chips, and opens transactions sheet', (tester) async {
      hiveService.budgets = [
        BudgetModel(
          categoryTitle: 'Food',
          limitAmount: 1000,
          period: BudgetPeriod.monthly,
        ),
        BudgetModel(
          categoryTitle: 'Transport',
          limitAmount: 500,
          period: BudgetPeriod.monthly,
        ),
      ];
      hiveService.transactions = [
        TransactionModel(
          id: 'tx1',
          title: 'Food',
          amount: 350,
          date: DateTime(2026, 12, 3, 14),
          isExpense: true,
        ),
        TransactionModel(
          id: 'tx2',
          title: 'Food',
          amount: 900,
          date: DateTime(2026, 11, 15, 11),
          isExpense: true,
        ),
      ];

      final cubit = BudgetHistoryCubit(
        hiveService,
        nowProvider: () => DateTime(2026, 12, 4),
      );
      addTearDown(cubit.close);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BlocProvider.value(
              value: cubit,
              child: const BudgetHistoryViewBody(),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(BudgetHistorySummaryCard), findsOneWidget);
      expect(find.byType(BudgetHistoryChart), findsOneWidget);
      expect(find.text('All Budgets'), findsOneWidget);
      expect(find.text('2 Months'), findsOneWidget);
      expect(find.text('2 Active'), findsNothing);

      // Tap 'Food' filter chip
      await tester.tap(find.text('Food').first);
      await tester.pumpAndSettle();

      expect(
        (cubit.state as BudgetHistorySuccess).selectedCategoryTitle,
        'Food',
      );
      expect(find.text('Food Budget'), findsOneWidget);

      // Scroll down to lazily built Period Breakdown cards
      await tester.drag(find.byType(CustomScrollView), const Offset(0, -350));
      await tester.pumpAndSettle();

      expect(find.byType(BudgetHistoryPeriodCard), findsNWidgets(2));
      expect(find.text('December 2026'), findsOneWidget);
      expect(find.text('November 2026'), findsOneWidget);
      expect(find.text('Current'), findsOneWidget);
      expect(find.text('Tap to inspect expenses'), findsNWidgets(2));

      // Tap December 2026 card to open transactions bottom sheet
      await tester.tap(find.text('December 2026'));
      await tester.pumpAndSettle();

      expect(find.byType(BudgetHistoryTransactionsSheet), findsOneWidget);
      expect(find.text('-USD 350.00'), findsOneWidget);
    });

    testWidgets('BudgetHistoryPeriodList lazily builds only visible cards', (tester) async {
      final now = DateTime(2026, 12, 4);
      hiveService.budgets = [
        BudgetModel(
          categoryTitle: 'Food',
          limitAmount: 1000,
          period: BudgetPeriod.weekly,
        ),
      ];
      hiveService.transactions = [
        TransactionModel(
          title: 'Food',
          amount: 100,
          date: now.subtract(const Duration(days: 7 * 20)),
          isExpense: true,
        ),
      ];

      final periods = BudgetHistoryHelper.buildHistory(
        budgets: hiveService.budgets,
        transactions: hiveService.transactions,
        hiveService: hiveService,
        period: BudgetPeriod.weekly,
        now: now,
        maxPeriods: 20,
      );

      expect(periods.length, 20);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomScrollView(
              slivers: [
                BudgetHistoryPeriodList(
                  periods: periods,
                  currency: 'USD',
                  allTransactions: hiveService.transactions,
                  isSingleCategory: true,
                ),
              ],
            ),
          ),
        ),
      );

      final builtCards = tester.widgetList<BudgetHistoryPeriodCard>(
        find.byType(BudgetHistoryPeriodCard),
      );
      expect(builtCards.length, greaterThan(0));
      expect(builtCards.length, lessThan(20));
    });

    testWidgets('BudgetViewBody displays history action button', (tester) async {
      final budgetCubit = BudgetCubit(hiveService)..loadBudgets();
      addTearDown(budgetCubit.close);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: BlocProvider.value(
              value: budgetCubit,
              child: const BudgetViewBody(),
            ),
          ),
        ),
      );

      expect(find.byTooltip('Budget History'), findsOneWidget);
      expect(find.byIcon(Icons.history_rounded), findsOneWidget);
    });
  });
}
