import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/reports/data/models/category_net_item.dart';
import 'package:money_flow/features/reports/data/models/report_period.dart';
import 'package:money_flow/features/reports/data/reports_category_net_helper.dart';
import 'package:money_flow/features/reports/view_models/category_nets_cubit/category_nets_cubit.dart';
import 'package:money_flow/features/reports/views/category_nets_view.dart';
import 'package:money_flow/features/reports/views/widgets/reports_category_nets_card.dart';
import 'package:money_flow/features/settings/data/models/user_model.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

void main() {
  group('ReportsCategoryNetHelper', () {
    test('groups, computes net income/expense, sorts, and filters', () {
      final now = DateTime(2026, 12, 4, 12);
      final transactions = [
        TransactionModel(
          title: 'Food',
          amount: 1500,
          date: DateTime(2026, 12, 4),
          isExpense: true,
        ),
        TransactionModel(
          title: 'Food',
          amount: 800,
          date: DateTime(2026, 12, 3),
          isExpense: true,
        ),
        TransactionModel(
          title: 'Bonus',
          amount: 6000,
          date: DateTime(2026, 12, 2),
          isExpense: false,
        ),
        TransactionModel(
          title: 'Transport',
          amount: 450,
          date: DateTime(2026, 12, 1),
          isExpense: true,
        ),
        TransactionModel(
          title: 'Freelance',
          amount: 500,
          date: DateTime(2026, 12, 1),
          isExpense: false,
        ),
        TransactionModel(
          title: 'Freelance',
          amount: 200,
          date: DateTime(2026, 12, 2),
          isExpense: true,
        ),
      ];

      final items = ReportsCategoryNetHelper.build(
        transactions,
        ReportPeriod.daily,
        now: now,
      );

      expect(items.length, 4);
      expect(items[0].title, 'Bonus');
      expect(items[0].netAmount, 6000);
      expect(items[0].isNetIncome, isTrue);

      expect(items[1].title, 'Food');
      expect(items[1].netAmount, -2300);
      expect(items[1].transactionCount, 2);
      expect(items[1].isNetIncome, isFalse);

      expect(items[2].title, 'Transport');
      expect(items[2].netAmount, -450);

      expect(items[3].title, 'Freelance');
      expect(items[3].netAmount, 300);

      expect(ReportsCategoryNetHelper.sumNetIncome(items), 6300);
      expect(ReportsCategoryNetHelper.sumNetExpense(items), 2750);

      final incomeOnly = ReportsCategoryNetHelper.filterItems(
        items,
        CategoryNetFilter.income,
      );
      expect(incomeOnly.map((e) => e.title), ['Bonus', 'Freelance']);

      final expenseOnly = ReportsCategoryNetHelper.filterItems(
        items,
        CategoryNetFilter.expense,
      );
      expect(expenseOnly.map((e) => e.title), ['Food', 'Transport']);
    });
  });

  group('CategoryNetsCubit & navigation', () {
    late Directory tempDir;

    setUpAll(() {
      HiveService.registerAdapters();
    });

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('category_nets_test_');
      Hive.init(tempDir.path);
      await HiveService.openBoxes();
      await HiveService.saveUserModel(
        UserModel(name: 'Test', defaultCurrency: 'EGP', isFirstTime: false),
      );
      final now = DateTime.now();
      await HiveService.instance.addTransactions([
        TransactionModel(
          title: 'Bonus',
          amount: 6000,
          date: now,
          isExpense: false,
        ),
        TransactionModel(
          title: 'Food',
          amount: 2300,
          date: now,
          isExpense: true,
        ),
        TransactionModel(
          title: 'Transport',
          amount: 500,
          date: now,
          isExpense: true,
        ),
        TransactionModel(
          title: 'Coffee',
          amount: 120,
          date: now,
          isExpense: true,
        ),
      ]);
    });

    tearDown(() async {
      await Hive.close();
      if (tempDir.existsSync()) {
        await tempDir.delete(recursive: true);
      }
    });

    test('CategoryNetsCubit loads and filters categories', () async {
      final cubit = CategoryNetsCubit(
        HiveService(),
        initialPeriod: ReportPeriod.weekly,
      );

      expect(cubit.state, isA<CategoryNetsSuccess>());
      var state = cubit.state as CategoryNetsSuccess;
      expect(state.items.length, 4);
      expect(state.totalNetIncome, 6000);
      expect(state.totalNetExpense, 2920);

      cubit.changeFilter(CategoryNetFilter.income);
      state = cubit.state as CategoryNetsSuccess;
      expect(state.items.length, 1);
      expect(state.items.first.title, 'Bonus');

      cubit.changeFilter(CategoryNetFilter.expense);
      state = cubit.state as CategoryNetsSuccess;
      expect(state.items.length, 3);

      await cubit.close();
    });

    testWidgets(
      'ReportsCategoryNetsCard shows top 3 and navigates to CategoryNetsView',
      (tester) async {
        final items = ReportsCategoryNetHelper.build(
          HiveService.instance.getTransactions(),
          ReportPeriod.weekly,
        );

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: ReportsCategoryNetsCard(
                items: items,
                currency: 'EGP',
                selectedPeriod: ReportPeriod.weekly,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.text('Category Nets'), findsOneWidget);
        expect(find.text('See all (4)'), findsOneWidget);
        expect(find.text('Bonus'), findsOneWidget);
        expect(find.text('+EGP 6000'), findsOneWidget);
        expect(find.text('Food'), findsOneWidget);
        expect(find.text('-EGP 2300'), findsOneWidget);
        expect(find.text('Transport'), findsOneWidget);
        expect(find.text('Coffee'), findsNothing);

        await tester.tap(find.byType(ReportsCategoryNetsCard));
        await tester.pumpAndSettle();

        expect(find.byType(CategoryNetsView), findsOneWidget);
        expect(find.text('Coffee'), findsOneWidget);
      },
    );
  });
}
