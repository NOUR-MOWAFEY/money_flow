import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/settings/view_model/auto_keyboard_cubit/auto_keyboard_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/preferences_section.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';
import 'package:money_flow/features/transactions/view_models/transactions_cubit/transactions_cubit.dart';
import 'package:money_flow/features/transactions/views/add_transaction_view.dart';
import 'package:money_flow/features/transactions/views/widgets/amount_field.dart';
import 'package:money_flow/features/transactions/views/widgets/edit_transaction_view_body.dart';

void main() {
  late Directory tempDir;

  setUpAll(() {
    HiveService.registerAdapters();
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('autofocus_test_');
    Hive.init(tempDir.path);
    await HiveService.openBoxes();
  });

  tearDown(() async {
    await Hive.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('AutoKeyboardCubit defaults to true and persists toggle', () async {
    final cubit = AutoKeyboardCubit();
    expect(cubit.state, isTrue);

    await cubit.toggle();
    expect(cubit.state, isFalse);
    expect(HiveService.instance.userStorage.isAutoShowKeyboardEnabled, isFalse);

    await cubit.setEnabled(true);
    expect(cubit.state, isTrue);
    expect(HiveService.instance.userStorage.isAutoShowKeyboardEnabled, isTrue);

    await cubit.close();
  });

  testWidgets(
    'AddTransactionView automatically focuses amount field when preference is enabled',
    (tester) async {
      final cubit = TransactionsCubit(HiveService.instance);

      await tester.pumpWidget(
        BlocProvider<TransactionsCubit>.value(
          value: cubit,
          child: const MaterialApp(home: AddTransactionView()),
        ),
      );
      await tester.pumpAndSettle();

      final amountField = tester.widget<AmountField>(find.byType(AmountField));
      expect(amountField.autofocus, isTrue);

      final editableText = tester.widget<EditableText>(
        find.descendant(
          of: find.byType(AmountField),
          matching: find.byType(EditableText),
        ),
      );
      expect(editableText.focusNode.hasFocus, isTrue);

      await cubit.close();
    },
  );

  testWidgets(
    'AddTransactionView does not autofocus amount field when preference is disabled',
    (tester) async {
      await tester.runAsync(() async {
        await HiveService.instance.userStorage.setAutoShowKeyboardEnabled(false);
      });

      final cubit = TransactionsCubit(HiveService.instance);

      await tester.pumpWidget(
        BlocProvider<TransactionsCubit>.value(
          value: cubit,
          child: const MaterialApp(home: AddTransactionView()),
        ),
      );
      await tester.pumpAndSettle();

      final amountField = tester.widget<AmountField>(find.byType(AmountField));
      expect(amountField.autofocus, isFalse);

      final editableText = tester.widget<EditableText>(
        find.descendant(
          of: find.byType(AmountField),
          matching: find.byType(EditableText),
        ),
      );
      expect(editableText.focusNode.hasFocus, isFalse);

      await cubit.close();
    },
  );

  testWidgets('PreferencesSection displays and toggles Auto Show Keyboard', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(child: PreferencesSection()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Auto Show Keyboard'), findsOneWidget);
    expect(find.text('Focus amount in Add Transaction'), findsOneWidget);

    await tester.runAsync(() async {
      await HiveService.instance.userStorage.setAutoShowKeyboardEnabled(false);
    });
    await tester.pumpAndSettle();

    expect(find.text('Tap amount field manually'), findsOneWidget);
    expect(
      HiveService.instance.userStorage.isAutoShowKeyboardEnabled,
      isFalse,
    );
  });

  testWidgets('EditTransactionViewBody does not autofocus amount field', (
    tester,
  ) async {
    final cubit = TransactionsCubit(HiveService.instance);
    final tx = TransactionModel(
      title: 'Food',
      amount: 50,
      date: DateTime(2026, 6, 1),
      isExpense: true,
    );

    await tester.pumpWidget(
      BlocProvider<TransactionsCubit>.value(
        value: cubit,
        child: MaterialApp(
          home: Scaffold(
            body: EditTransactionViewBody(transactionModel: tx),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final amountField = tester.widget<AmountField>(find.byType(AmountField));
    expect(amountField.autofocus, isFalse);

    final editableText = tester.widget<EditableText>(
      find.descendant(
        of: find.byType(AmountField),
        matching: find.byType(EditableText),
      ),
    );
    expect(editableText.focusNode.hasFocus, isFalse);

    await cubit.close();
  });
}
