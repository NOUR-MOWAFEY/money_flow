import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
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
          title: 'Delete',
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
    ShowConfirmationDialog.show(
      context,
      title: 'Delete Budget',
      description:
          'Are you sure you want to delete the "${cubit.budget.categoryTitle}" budget? This action cannot be undone.',
      onConfirm: cubit.deleteBudget,
    );
  }
}
