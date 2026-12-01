import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_toggle_switch.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/models/pinned_category_ref.dart';
import 'package:money_flow/features/settings/data/pinned_categories_resolver.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_cubit.dart';
import 'package:money_flow/features/settings/views/pinned_categories_view.dart';
import 'package:money_flow/features/settings/views/widgets/pinned_categories_section.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';
import 'package:money_flow/features/transactions/view_models/transactions_cubit/transactions_cubit.dart';
import 'package:money_flow/features/transactions/views/widgets/add_transaction_view_body.dart';
import 'package:money_flow/features/transactions/views/widgets/amount_field.dart';
import 'package:money_flow/features/transactions/views/widgets/pinned_category_chip.dart';

void main() {
  late Directory tempDir;

  setUpAll(() {
    HiveService.registerAdapters();
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('pinned_categories_test_');
    Hive.init(tempDir.path);
    await HiveService.openBoxes();
  });

  tearDown(() async {
    await Hive.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('PinnedCategoriesResolver & Storage', () {
    test('storage enforces at most 4 pinned categories', () async {
      final storage = HiveService.instance.pinnedCategoriesStorage;
      final refs = [
        const PinnedCategoryRef(
          title: 'Food',
          categoryType: CategoryType.expenses,
        ),
        const PinnedCategoryRef(
          title: 'Transport',
          categoryType: CategoryType.expenses,
        ),
        const PinnedCategoryRef(
          title: 'Shopping',
          categoryType: CategoryType.expenses,
        ),
        const PinnedCategoryRef(
          title: 'Salary',
          categoryType: CategoryType.income,
        ),
        const PinnedCategoryRef(
          title: 'Rent',
          categoryType: CategoryType.expenses,
        ),
      ];

      await storage.savePinnedRefs(refs);
      final saved = storage.getPinnedRefs();

      expect(saved.length, 4);
      expect(saved.map((r) => r.title), [
        'Food',
        'Transport',
        'Shopping',
        'Salary',
      ]);
    });

    test('computeMostUsedCategories returns top 4 ordered by frequency', () {
      final allCategories = PinnedCategoriesResolver.getAllCategories(
        HiveService.instance,
      );
      final now = DateTime(2026, 6, 1);

      final transactions = [
        // Food x3
        TransactionModel(title: 'Food', amount: 20, date: now, isExpense: true),
        TransactionModel(
          title: 'Food',
          amount: 30,
          date: now.subtract(const Duration(days: 1)),
          isExpense: true,
        ),
        TransactionModel(
          title: 'Food',
          amount: 15,
          date: now.subtract(const Duration(days: 2)),
          isExpense: true,
        ),
        // Salary x2 (income)
        TransactionModel(
          title: 'Salary',
          amount: 1000,
          date: now,
          isExpense: false,
        ),
        TransactionModel(
          title: 'Salary',
          amount: 1000,
          date: now.subtract(const Duration(days: 30)),
          isExpense: false,
        ),
        // Coffee x2 (older than Salary)
        TransactionModel(
          title: 'Coffee',
          amount: 5,
          date: now.subtract(const Duration(days: 3)),
          isExpense: true,
        ),
        TransactionModel(
          title: 'Coffee',
          amount: 5,
          date: now.subtract(const Duration(days: 4)),
          isExpense: true,
        ),
        // Transport x1
        TransactionModel(
          title: 'Transport',
          amount: 10,
          date: now,
          isExpense: true,
        ),
        // Rent x1 (older)
        TransactionModel(
          title: 'Rent',
          amount: 500,
          date: now.subtract(const Duration(days: 10)),
          isExpense: true,
        ),
        // Environment transaction should be ignored
        TransactionModel(
          title: 'Environment: Trip',
          amount: 200,
          date: now,
          isExpense: true,
          environmentId: 'env1',
        ),
      ];

      final mostUsed = PinnedCategoriesResolver.computeMostUsedCategories(
        transactions: transactions,
        allCategories: allCategories,
      );

      expect(mostUsed.length, 4);
      expect(mostUsed.map((c) => c.title).toList(), [
        'Food',
        'Salary',
        'Coffee',
        'Transport',
      ]);
      expect(mostUsed[1].categoryType, CategoryType.income);
    });
  });

  group('PinnedCategoriesCubit', () {
    test('toggles categories up to 4 and rejects 5th', () async {
      final cubit = PinnedCategoriesCubit(HiveService.instance)..load();

      expect(
        await cubit.toggleCategory(AppCategories.expenseCategories[0]),
        isTrue,
      );
      expect(
        await cubit.toggleCategory(AppCategories.expenseCategories[1]),
        isTrue,
      );
      expect(
        await cubit.toggleCategory(AppCategories.expenseCategories[2]),
        isTrue,
      );
      expect(
        await cubit.toggleCategory(AppCategories.incomeCategories[0]),
        isTrue,
      );
      expect(cubit.state.pinnedCount, 4);

      // 5th category rejected
      expect(
        await cubit.toggleCategory(AppCategories.expenseCategories[3]),
        isFalse,
      );
      expect(cubit.state.pinnedCount, 4);

      // Unpinning one allows pinning another
      expect(
        await cubit.toggleCategory(AppCategories.expenseCategories[0]),
        isTrue,
      );
      expect(cubit.state.pinnedCount, 3);
      expect(
        await cubit.toggleCategory(AppCategories.expenseCategories[3]),
        isTrue,
      );
      expect(cubit.state.pinnedCount, 4);

      await cubit.close();
    });

    test('switches between pinned and mostUsed modes', () async {
      await HiveService.instance.addTransaction(
        TransactionModel(
          title: 'Freelance',
          amount: 500,
          date: DateTime(2026, 6, 1),
          isExpense: false,
        ),
      );

      final cubit = PinnedCategoriesCubit(HiveService.instance)..load();
      await cubit.toggleCategory(AppCategories.expenseCategories[0]);
      expect(cubit.state.activeQuickCategories.map((c) => c.title), ['Food']);

      await cubit.setMode(PinnedCategoriesMode.mostUsed);
      expect(cubit.state.mode, PinnedCategoriesMode.mostUsed);
      expect(cubit.state.activeQuickCategories.map((c) => c.title), [
        'Freelance',
      ]);

      await cubit.close();
    });
  });

  group('Widget Integration', () {
    testWidgets(
      'clicking pinned category in AddTransactionViewBody selects category and its type',
      (tester) async {
        await tester.runAsync(() async {
          final storage = HiveService.instance.pinnedCategoriesStorage;
          await storage.savePinnedRefs([
            const PinnedCategoryRef(
              title: 'Food',
              categoryType: CategoryType.expenses,
            ),
            const PinnedCategoryRef(
              title: 'Salary',
              categoryType: CategoryType.income,
            ),
          ]);
        });

        final transactionsCubit = TransactionsCubit(HiveService.instance);

        await tester.pumpWidget(
          BlocProvider<TransactionsCubit>.value(
            value: transactionsCubit,
            child: const MaterialApp(
              home: Scaffold(
                body: SizedBox(
                  width: 400,
                  height: 800,
                  child: AddTransactionViewBody(),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        expect(find.byType(PinnedCategoryChip), findsNWidgets(2));

        // Initially type toggle is expenses
        final toggleBefore = tester.widget<CustomToggleSwitch<CategoryType>>(
          find.byType(CustomToggleSwitch<CategoryType>),
        );
        expect(toggleBefore.current, CategoryType.expenses);

        // Amount field starts focused; tapping a pinned category should unfocus it
        final amountEditableBefore = tester.widget<EditableText>(
          find.descendant(
            of: find.byType(AmountField),
            matching: find.byType(EditableText),
          ),
        );
        expect(amountEditableBefore.focusNode.hasFocus, isTrue);

        // Tap income pinned category "Salary" (icon: Icons.work)
        await tester.tap(find.byIcon(AppCategories.incomeCategories[0].icon));
        await tester.pumpAndSettle();

        final amountEditableAfter = tester.widget<EditableText>(
          find.descendant(
            of: find.byType(AmountField),
            matching: find.byType(EditableText),
          ),
        );
        expect(amountEditableAfter.focusNode.hasFocus, isFalse);

        // Both category field and category type toggle update automatically
        final toggleAfter = tester.widget<CustomToggleSwitch<CategoryType>>(
          find.byType(CustomToggleSwitch<CategoryType>),
        );
        expect(toggleAfter.current, CategoryType.income);
        expect(find.text('Salary'), findsOneWidget);

        await transactionsCubit.close();
      },
    );

    testWidgets(
      'mostUsed mode shows top 4 most used categories under category field',
      (tester) async {
        await tester.runAsync(() async {
          await HiveService.instance.pinnedCategoriesStorage.setMode(
            PinnedCategoriesMode.mostUsed,
          );
          final now = DateTime(2026, 6, 1);
          for (final title in [
            'Food',
            'Food',
            'Food',
            'Transport',
            'Transport',
            'Coffee',
            'Coffee',
            'Salary',
            'Rent',
          ]) {
            await HiveService.instance.addTransaction(
              TransactionModel(
                title: title,
                amount: 10,
                date: now,
                isExpense: title != 'Salary',
              ),
            );
          }
        });

        final transactionsCubit = TransactionsCubit(HiveService.instance);

        await tester.pumpWidget(
          BlocProvider<TransactionsCubit>.value(
            value: transactionsCubit,
            child: const MaterialApp(
              home: Scaffold(
                body: SizedBox(
                  width: 400,
                  height: 800,
                  child: AddTransactionViewBody(),
                ),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        // At most 4 chips shown even though 5 distinct categories were used
        expect(find.byType(PinnedCategoryChip), findsNWidgets(4));
        expect(find.text('Most Used Categories'), findsOneWidget);
        expect(find.byIcon(Icons.fastfood), findsOneWidget); // Food
        expect(find.byIcon(Icons.directions_car), findsOneWidget); // Transport
        expect(find.byIcon(Icons.local_cafe), findsOneWidget); // Coffee
        expect(find.byIcon(Icons.work), findsOneWidget); // Salary
        expect(find.byIcon(Icons.home), findsNothing); // Rent

        await transactionsCubit.close();
      },
    );

    testWidgets(
      'PinnedCategoriesSection and PinnedCategoriesView render correctly',
      (tester) async {
        await tester.pumpWidget(
          const MaterialApp(home: Scaffold(body: PinnedCategoriesSection())),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.text('Pinned Categories'), findsOneWidget);
        expect(find.text('Quick Categories'), findsOneWidget);

        await tester.pumpWidget(
          const MaterialApp(home: PinnedCategoriesView()),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        expect(find.text('Quick Selection Mode'), findsOneWidget);
        expect(find.text('Selected Categories'), findsOneWidget);
        expect(find.text('Choose Categories'), findsOneWidget);
      },
    );
  });
}
