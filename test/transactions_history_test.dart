import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/constants/app_theme.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';
import 'package:money_flow/features/transactions/views/widgets/custom_floating_action_button.dart';
import 'package:money_flow/features/transactions_history/data/models/transaction_date_filter.dart';
import 'package:money_flow/features/transactions_history/data/models/transaction_history_filter.dart';
import 'package:money_flow/features/transactions_history/data/models/transaction_sort_option.dart';
import 'package:money_flow/features/transactions_history/data/models/transaction_type_filter.dart';
import 'package:money_flow/features/transactions_history/view_model/transactions_history_cubit/transactions_history_cubit.dart';
import 'package:money_flow/features/transactions_history/view_model/transactions_history_scroll_controller.dart';
import 'package:money_flow/features/transactions_history/views/transactions_history_view.dart';
import 'package:money_flow/features/transactions_history/views/widgets/scroll_to_top_button.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_list.dart';
import 'package:money_flow/features/transactions_history/views/widgets/transactions_history_tile.dart';

class FakeHiveService implements HiveService {
  List<TransactionModel> transactions = [];
  List<CategoryModel> categories = [];

  final _transactionsController = StreamController<BoxEvent>.broadcast();
  final _categoriesController = StreamController<BoxEvent>.broadcast();
  final _environmentsController = StreamController<BoxEvent>.broadcast();

  @override
  Stream<BoxEvent> watchTransactions() => _transactionsController.stream;

  @override
  Stream<BoxEvent> watchCategories() => _categoriesController.stream;

  @override
  Stream<BoxEvent> watchEnvironments() => _environmentsController.stream;

  @override
  bool isTransactionEnvironmentActive(TransactionModel transaction) =>
      transaction.isEnvironmentLinked;

  @override
  List<TransactionModel> getTransactions() => List.from(transactions);

  @override
  List<CategoryModel> getCategories() => List.from(categories);

  @override
  Future<void> deleteTransaction(TransactionModel transaction) async {
    transactions.removeWhere((t) => t == transaction);
    _transactionsController.add(BoxEvent(null, null, false));
  }

  void dispose() {
    _transactionsController.close();
    _categoriesController.close();
    _environmentsController.close();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  group('TransactionHistoryFilter Model Tests', () {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day, 12);
    final yesterday = today.subtract(const Duration(days: 1));
    final lastMonth = DateTime(now.year, now.month - 1, 15);

    final expenseItem = TransactionModel(
      title: 'Groceries',
      amount: 150.0,
      isExpense: true,
      date: today,
    );

    final incomeItem = TransactionModel(
      title: 'Salary',
      amount: 5000.0,
      isExpense: false,
      date: yesterday,
    );

    final oldExpenseItem = TransactionModel(
      title: 'Coffee',
      amount: 25.0,
      isExpense: true,
      date: lastMonth,
    );

    test('default filter matches all transactions', () {
      const filter = TransactionHistoryFilter.initial;
      expect(filter.isFiltered, false);
      expect(filter.matches(expenseItem), true);
      expect(filter.matches(incomeItem), true);
      expect(filter.matches(oldExpenseItem), true);
    });

    test('search query matches title and amount', () {
      final titleFilter = const TransactionHistoryFilter().copyWith(
        searchQuery: 'groce',
      );
      expect(titleFilter.matches(expenseItem), true);
      expect(titleFilter.matches(incomeItem), false);

      final amountFilter = const TransactionHistoryFilter().copyWith(
        searchQuery: '5000',
      );
      expect(amountFilter.matches(incomeItem), true);
      expect(amountFilter.matches(expenseItem), false);
    });

    test('type filter filters expense vs income', () {
      final expenseFilter = const TransactionHistoryFilter().copyWith(
        typeFilter: TransactionTypeFilter.expenses,
      );
      expect(expenseFilter.matches(expenseItem), true);
      expect(expenseFilter.matches(incomeItem), false);

      final incomeFilter = const TransactionHistoryFilter().copyWith(
        typeFilter: TransactionTypeFilter.income,
      );
      expect(incomeFilter.matches(expenseItem), false);
      expect(incomeFilter.matches(incomeItem), true);
    });

    test('date filter matches today, thisMonth, customRange', () {
      final todayFilter = const TransactionHistoryFilter().copyWith(
        dateFilter: TransactionDateFilter.today,
      );
      expect(todayFilter.matches(expenseItem), true);
      expect(todayFilter.matches(yesterdayItem(yesterday)), false);

      final customFilter = const TransactionHistoryFilter().copyWith(
        dateFilter: TransactionDateFilter.custom,
        customDateRange: DateTimeRange(
          start: today.subtract(const Duration(days: 2)),
          end: today.add(const Duration(days: 1)),
        ),
      );
      expect(customFilter.matches(expenseItem), true);
      expect(customFilter.matches(incomeItem), true);
      expect(customFilter.matches(oldExpenseItem), false);
    });

    test('sort option comparator orders correctly', () {
      final list = [expenseItem, incomeItem, oldExpenseItem];

      // Date Desc (newest first)
      list.sort(TransactionSortOption.dateDesc.compare);
      expect(list.first.title, 'Groceries');

      // Amount Desc
      list.sort(TransactionSortOption.amountDesc.compare);
      expect(list.first.title, 'Salary');
      expect(list.last.title, 'Coffee');

      // Amount Asc
      list.sort(TransactionSortOption.amountAsc.compare);
      expect(list.first.title, 'Coffee');
    });
  });

  group('TransactionsHistoryCubit Tests', () {
    late FakeHiveService fakeHiveService;
    late TransactionsHistoryCubit cubit;

    final t1 = TransactionModel(
      title: 'Supermarket',
      amount: 200,
      isExpense: true,
      date: DateTime.now(),
    );
    final t2 = TransactionModel(
      title: 'Bonus',
      amount: 1000,
      isExpense: false,
      date: DateTime.now().subtract(const Duration(hours: 2)),
    );

    setUp(() {
      fakeHiveService = FakeHiveService();
      fakeHiveService.transactions = [t1, t2];
      cubit = TransactionsHistoryCubit(fakeHiveService);
    });

    tearDown(() {
      cubit.close();
      fakeHiveService.dispose();
    });

    test('loadTransactions emits TransactionsHistorySuccess with correct stats', () {
      cubit.loadTransactions();
      final state = cubit.state;
      expect(state, isA<TransactionsHistorySuccess>());
      final success = state as TransactionsHistorySuccess;
      expect(success.filteredTransactions.length, 2);
      expect(success.totalIncome, 1000);
      expect(success.totalExpense, 200);
      expect(success.netBalance, 800);
    });

    test('updateTypeFilter updates filtered items', () {
      cubit.loadTransactions();
      cubit.updateTypeFilter(TransactionTypeFilter.expenses);
      final state = cubit.state as TransactionsHistorySuccess;
      expect(state.filteredTransactions.length, 1);
      expect(state.filteredTransactions.first.title, 'Supermarket');
      expect(state.totalExpense, 200);
      expect(state.totalIncome, 0);
    });

    test('updateSearchQuery filters items by text', () {
      cubit.loadTransactions();
      cubit.updateSearchQuery('bonus');
      final state = cubit.state as TransactionsHistorySuccess;
      expect(state.filteredTransactions.length, 1);
      expect(state.filteredTransactions.first.title, 'Bonus');
    });

    test('resetFilters restores initial state', () {
      cubit.loadTransactions();
      cubit.updateTypeFilter(TransactionTypeFilter.income);
      cubit.updateSearchQuery('random');
      expect((cubit.state as TransactionsHistorySuccess).filteredTransactions.isEmpty, true);

      cubit.resetFilters();
      final state = cubit.state as TransactionsHistorySuccess;
      expect(state.filteredTransactions.length, 2);
      expect(state.filter.isFiltered, false);
    });

    test('deleteTransaction removes transaction and updates state', () async {
      cubit.loadTransactions();
      await cubit.deleteTransaction(t1);
      final state = cubit.state as TransactionsHistorySuccess;
      expect(state.filteredTransactions.length, 1);
      expect(state.filteredTransactions.first.title, 'Bonus');
    });

    test('deleteTransaction prevents deleting environment-linked transaction',
        () async {
      final envTx = TransactionModel(
        title: 'Environment: Project X',
        amount: 300,
        isExpense: true,
        date: DateTime.now(),
        environmentId: 'env_x',
      );
      fakeHiveService.transactions.add(envTx);
      cubit.loadTransactions();

      await cubit.deleteTransaction(envTx);
      expect(cubit.state, isA<TransactionsHistoryFailure>());
      expect(fakeHiveService.transactions.contains(envTx), isTrue);
    });

    test('flattenedItems builds date headers with day totals and transaction items', () {
      final now = DateTime.now();
      final yesterday = now.subtract(const Duration(days: 1));
      fakeHiveService.transactions = [
        TransactionModel(
          title: 'Lunch',
          amount: 120,
          isExpense: true,
          date: now,
        ),
        TransactionModel(
          title: 'Freelance',
          amount: 500,
          isExpense: false,
          date: now.subtract(const Duration(minutes: 10)),
        ),
        TransactionModel(
          title: 'Coffee',
          amount: 40,
          isExpense: true,
          date: yesterday,
        ),
      ];

      cubit.loadTransactions();
      final state = cubit.state as TransactionsHistorySuccess;

      expect(state.flattenedItems.length, 5);
      final todayHeader =
          state.flattenedItems[0] as TransactionsHistoryDateHeaderItem;
      expect(todayHeader.dayTotal, 380);
      expect(
        state.flattenedItems[1],
        isA<TransactionsHistoryTransactionItem>(),
      );
      expect(
        state.flattenedItems[2],
        isA<TransactionsHistoryTransactionItem>(),
      );

      final yesterdayHeader =
          state.flattenedItems[3] as TransactionsHistoryDateHeaderItem;
      expect(yesterdayHeader.dayTotal, -40);
      expect(
        state.flattenedItems[4],
        isA<TransactionsHistoryTransactionItem>(),
      );
    });

    testWidgets('TransactionsHistoryList lazily builds only visible tiles',
        (tester) async {
      final baseDate = DateTime(2026, 12, 4, 12);
      fakeHiveService.transactions = List.generate(
        200,
        (i) => TransactionModel(
          id: 'tx_$i',
          title: 'Item $i',
          amount: 10.0 + i,
          isExpense: true,
          date: baseDate.subtract(Duration(hours: i)),
        ),
      );

      cubit.loadTransactions();
      final state = cubit.state as TransactionsHistorySuccess;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: CustomScrollView(
              slivers: [
                TransactionsHistoryList(
                  items: state.flattenedItems,
                  findCategory: state.findCategory,
                  isEnvironmentActive: state.isTransactionEnvironmentActive,
                ),
              ],
            ),
          ),
        ),
      );

      final builtTiles = tester.widgetList<TransactionsHistoryTile>(
        find.byType(TransactionsHistoryTile),
      );
      expect(builtTiles.length, greaterThan(0));
      expect(builtTiles.length, lessThan(30));
    });
  });

  group('TransactionsHistoryView ScrollToTopButton Tests', () {
    late Directory tempDir;
    late FakeHiveService fakeHiveService;

    setUpAll(() {
      HiveService.registerAdapters();
    });

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp(
        'transactions_history_view_test_',
      );
      Hive.init(tempDir.path);
      await HiveService.openBoxes();

      final baseDate = DateTime(2026, 12, 4, 12);
      fakeHiveService = FakeHiveService()
        ..transactions = List.generate(
          60,
          (i) => TransactionModel(
            id: 'tx_$i',
            title: 'Item $i',
            amount: 10.0 + i,
            isExpense: true,
            date: baseDate.subtract(Duration(hours: i)),
          ),
        );
    });

    tearDown(() async {
      fakeHiveService.dispose();
      await Hive.close();
      if (tempDir.existsSync()) {
        await tempDir.delete(recursive: true);
      }
    });

    testWidgets(
      'shows scroll-to-top button above FAB on scroll down and scrolls to top on tap',
      (tester) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.buildTheme(
              style: AppThemeStyle.dark,
              primaryColor: const Color(0xFF007AFF),
            ),
            home: TransactionsHistoryView(hiveService: fakeHiveService),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byTooltip('Scroll to top'), findsNothing);

        final scrollableFinder = find.byType(CustomScrollView);
        await tester.drag(scrollableFinder, const Offset(0, -600));
        await tester.pumpAndSettle();

        final scrollToTopFinder = find.byTooltip('Scroll to top');
        expect(scrollToTopFinder, findsOneWidget);

        final scrollToTopRect = tester.getRect(scrollToTopFinder);
        final fabRect = tester.getRect(find.byType(CustomFloatingActionButton));
        expect(scrollToTopRect.bottom, lessThan(fabRect.top));

        await tester.tap(scrollToTopFinder);
        await tester.pumpAndSettle();

        final scrollView = tester.widget<CustomScrollView>(scrollableFinder);
        expect(scrollView.controller?.offset, 0);
        expect(find.byTooltip('Scroll to top'), findsNothing);
        expect(find.byType(ScrollToTopButton), findsOneWidget);
      },
    );

    testWidgets(
      'TransactionsHistoryScrollController notifies only when threshold is crossed',
      (tester) async {
        final controller = TransactionsHistoryScrollController(
          showThreshold: 150,
        );
        addTearDown(controller.dispose);

        var notifications = 0;
        controller.addListener(() => notifications++);

        await tester.pumpWidget(
          MaterialApp(
            home: ListView.builder(
              controller: controller.scrollController,
              itemCount: 40,
              itemBuilder: (_, index) =>
                  SizedBox(height: 60, child: Text('Row $index')),
            ),
          ),
        );

        expect(controller.showScrollToTop, isFalse);

        controller.scrollController.jumpTo(100);
        expect(controller.showScrollToTop, isFalse);
        expect(notifications, 0);

        controller.scrollController.jumpTo(220);
        expect(controller.showScrollToTop, isTrue);
        expect(notifications, 1);

        controller.scrollController.jumpTo(300);
        expect(controller.showScrollToTop, isTrue);
        expect(notifications, 1);

        final scrollFuture = controller.scrollToTop();
        await tester.pumpAndSettle();
        await scrollFuture;

        expect(controller.scrollController.offset, 0);
        expect(controller.showScrollToTop, isFalse);
        expect(notifications, 2);
      },
    );
  });
}

TransactionModel yesterdayItem(DateTime yesterday) => TransactionModel(
  title: 'Yesterday item',
  amount: 50,
  isExpense: true,
  date: yesterday,
);
