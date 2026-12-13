import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/models/pinned_category_ref.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_cubit.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_state.dart';
import 'package:money_flow/features/transactions/data/models/transaction_data_model.dart';
import 'package:money_flow/features/transactions/views/widgets/pinned_category_chip.dart';

class PinnedCategoriesBar extends StatelessWidget {
  const PinnedCategoriesBar({super.key, required this.addTransactionModel});

  final TransactionDataModel addTransactionModel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PinnedCategoriesCubit(HiveService.instance)..load(),
      child: BlocBuilder<PinnedCategoriesCubit, PinnedCategoriesState>(
        builder: (context, state) {
          final quickCategories = state.activeQuickCategories.take(4).toList();
          if (quickCategories.isEmpty) {
            return const SizedBox.shrink();
          }

          final label = state.mode == PinnedCategoriesMode.mostUsed
              ? context.l10n.txMostUsedCategories
              : context.l10n.txPinnedCategories;

          return SizedBox(
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  label,
                  color: AppColors.grey,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 8),
                ValueListenableBuilder<CategoryModel?>(
                  valueListenable: addTransactionModel.category,
                  builder: (context, selectedCategory, _) {
                    return ValueListenableBuilder<CategoryType>(
                      valueListenable: addTransactionModel.transactionType,
                      builder: (context, selectedType, _) {
                        return Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: quickCategories.map((category) {
                            final isSelected =
                                selectedCategory != null &&
                                selectedType == category.categoryType &&
                                PinnedCategoryRef.fromCategory(selectedCategory)
                                    .matches(category);

                            return PinnedCategoryChip(
                              category: category,
                              isSelected: isSelected,
                              onTap: () => _selectCategory(category),
                            );
                          }).toList(),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _selectCategory(CategoryModel category) {
    FocusManager.instance.primaryFocus?.unfocus();
    addTransactionModel.transactionType.value = category.categoryType;
    addTransactionModel.category.value = category;
  }
}
