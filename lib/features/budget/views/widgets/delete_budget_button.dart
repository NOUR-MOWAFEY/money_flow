import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/show_confirmation_dialog.dart';
import 'package:money_flow/core/widgets/custom_button.dart';
import 'package:money_flow/features/budget/view_models/edit_budget_cubit/edit_budget_cubit.dart';

class DeleteBudgetButton extends StatelessWidget {
  const DeleteBudgetButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditBudgetCubit, EditBudgetState>(
      builder: (context, state) {
        return CustomButton(
          title: context.l10n.commonDelete,
          color: AppColors.error,
          onTap: state is EditBudgetLoading
              ? null
              : () => _confirmDelete(context),
        );
      },
    );
  }

  void _confirmDelete(BuildContext context) {
    final cubit = context.read<EditBudgetCubit>();
    final l10n = context.l10n;
    final categoryTitle = context.localizedCategoryTitle(
      cubit.budget.categoryTitle,
    );
    ShowConfirmationDialog.show(
      context,
      title: l10n.budgetDeleteTitle,
      description: l10n.budgetDeleteConfirmDesc(categoryTitle),
      onConfirm: cubit.deleteBudget,
    );
  }
}
