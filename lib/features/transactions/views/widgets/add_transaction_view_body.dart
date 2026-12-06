import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_toggle_switch.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/data/pinned_categories_resolver.dart';
import 'package:money_flow/features/settings/view_model/auto_keyboard_cubit/auto_keyboard_cubit.dart';
import 'package:money_flow/features/transactions/data/models/transaction_data_model.dart';
import 'package:money_flow/features/transactions/views/widgets/add_transaction_view_buttons.dart';
import 'package:money_flow/features/transactions/views/widgets/transaction_fields.dart';

class AddTransactionViewBody extends StatefulWidget {
  const AddTransactionViewBody({
    super.key,
    this.initialCategoryTitle,
    this.initialIsExpense,
    this.initialAmount,
  });

  final String? initialCategoryTitle;
  final bool? initialIsExpense;
  final double? initialAmount;

  @override
  State<AddTransactionViewBody> createState() => _AddTransactionViewBodyState();
}

class _AddTransactionViewBodyState extends State<AddTransactionViewBody> {
  late TransactionDataModel addTransactionModel;

  @override
  void initState() {
    _initializeFieldsData();
    super.initState();
  }

  @override
  void dispose() {
    _disposeFieldsData();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.viewPadding,
        ),
        child: ListView(
          children: [
            const SizedBox(height: 18),

            // toggle switch
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: ValueListenableBuilder<CategoryType>(
                valueListenable: addTransactionModel.transactionType,
                builder: (context, currentType, _) {
                  return CustomToggleSwitch<CategoryType>(
                    current: currentType,
                    values: CategoryType.values,
                    onChanged: (CategoryType transactionType) {
                      addTransactionModel.category.value = null;
                      addTransactionModel.transactionType.value =
                          transactionType;
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 32),

            // all fields
            BlocProvider(
              create: (_) => AutoKeyboardCubit(),
              child: BlocBuilder<AutoKeyboardCubit, bool>(
                builder: (context, autoShowKeyboard) {
                  return TransactionFields(
                    addTransactionModel: addTransactionModel,
                    showPinnedCategories: true,
                    autofocusAmount: autoShowKeyboard,
                  );
                },
              ),
            ),

            const SizedBox(height: 28),

            // add button + calculator button
            AddTransactionViewButtons(addTransactionModel: addTransactionModel),

            const SizedBox(height: AppDimensions.viewBottomSpace),
          ],
        ),
      ),
    );
  }

  void _initializeFieldsData() {
    final initialType = widget.initialIsExpense == false
        ? CategoryType.income
        : CategoryType.expenses;

    CategoryModel? preselectedCategory;
    final rawTitle = widget.initialCategoryTitle?.trim();
    if (rawTitle != null && rawTitle.isNotEmpty) {
      final allCategories = PinnedCategoriesResolver.getAllCategories(
        HiveService.instance,
      );
      final targetLower = rawTitle.toLowerCase();
      for (final category in allCategories) {
        if (category.categoryType == initialType &&
            category.title.trim().toLowerCase() == targetLower) {
          preselectedCategory = category;
          break;
        }
      }
    }

    final initialAmountText =
        widget.initialAmount != null && widget.initialAmount! > 0
        ? HomeWidgetSettings.formatChipAmount(widget.initialAmount!)
        : '';

    addTransactionModel = TransactionDataModel(
      amountController: TextEditingController(text: initialAmountText),
      date: ValueNotifier(DateTime.now()),
      transactionType: ValueNotifier(initialType),
      category: ValueNotifier(preselectedCategory),
    );
  }

  void _disposeFieldsData() {
    addTransactionModel.category.dispose();
    addTransactionModel.amountController.dispose();
    addTransactionModel.date.dispose();
    addTransactionModel.transactionType.dispose();
  }
}
