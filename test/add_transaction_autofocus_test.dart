import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_flow/core/services/hive_service.dart';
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

  testWidgets(
    'AddTransactionView automatically focuses amount field and shows keyboard',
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
