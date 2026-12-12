import 'package:flutter/material.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/utils/get_category.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/data/pinned_categories_resolver.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class TransactionDataModel {
  final TextEditingController amountController;
  final ValueNotifier<DateTime> date;
  final ValueNotifier<CategoryType> transactionType;
  final ValueNotifier<CategoryModel?> category;

  TransactionDataModel({
    required this.amountController,
    required this.date,
    required this.transactionType,
    required this.category,
  });

  /// Creates form state for adding a transaction, resolving any preselected
  /// category, type, and formatted initial amount.
  factory TransactionDataModel.initial({
    String? initialCategoryTitle,
    bool? initialIsExpense,
    double? initialAmount,
    HiveService? hiveService,
  }) {
    final initialType = initialIsExpense == false
        ? CategoryType.income
        : CategoryType.expenses;

    CategoryModel? preselectedCategory;
    final rawTitle = initialCategoryTitle?.trim();
    if (rawTitle != null && rawTitle.isNotEmpty) {
      final allCategories = PinnedCategoriesResolver.getAllCategories(
        hiveService ?? HiveService.instance,
      );
      preselectedCategory = PinnedCategoriesResolver.findMatch(
        title: rawTitle,
        type: initialType,
        allCategories: allCategories,
      );
    }

    final initialAmountText = initialAmount != null && initialAmount > 0
        ? HomeWidgetSettings.formatChipAmount(initialAmount)
        : '';

    return TransactionDataModel(
      amountController: TextEditingController(text: initialAmountText),
      date: ValueNotifier(DateTime.now()),
      transactionType: ValueNotifier(initialType),
      category: ValueNotifier(preselectedCategory),
    );
  }

  /// Creates form state pre-populated from an existing [transaction].
  factory TransactionDataModel.fromModel(
    TransactionModel transaction, {
    CategoryModel? resolvedCategory,
    HiveService? hiveService,
  }) {
    final category =
        resolvedCategory ??
        getCategory(
          transaction.title,
          transaction.isExpense,
          hiveService ?? HiveService.instance,
        );

    final amountText = transaction.amount % 1 == 0
        ? transaction.amount.toInt().toString()
        : transaction.amount.toString();

    return TransactionDataModel(
      amountController: TextEditingController(text: amountText),
      date: ValueNotifier(transaction.date),
      transactionType: ValueNotifier(
        transaction.isExpense ? CategoryType.expenses : CategoryType.income,
      ),
      category: ValueNotifier(
        CategoryModel(
          title: category.title,
          icon: category.icon,
          color: category.color,
          categoryType: category.categoryType,
        ),
      ),
    );
  }

  /// Disposes all underlying controllers and value notifiers.
  void dispose() {
    category.dispose();
    amountController.dispose();
    date.dispose();
    transactionType.dispose();
  }
}
