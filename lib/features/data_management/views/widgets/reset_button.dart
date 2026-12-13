import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/core/widgets/custom_button.dart';
import 'package:money_flow/features/data_management/view_model/reset_cubit/reset_cubit.dart';
import 'package:money_flow/features/data_management/views/widgets/reset_confirm_dialog.dart';

class ResetButton extends StatelessWidget {
  const ResetButton({super.key});

  void _onResetPressed(BuildContext context) {
    final cubit = context.read<ResetCubit>();

    if (cubit.noneSelected) {
      ShowToastification.warning(
        context,
        context.l10n.dmSelectAtLeastOneReset,
      );
      return;
    }

    ResetConfirmDialog.show(
      context,
      itemCount: cubit.selectedItemsCount,
      onConfirm: cubit.resetSelectedData,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isBusy = context.select<ResetCubit, bool>(
      (cubit) => cubit.state is ResetInProgress,
    );

    return Padding(
      padding: const EdgeInsets.only(
        left: AppDimensions.viewPadding,
        right: AppDimensions.viewPadding,
        bottom: AppDimensions.viewBottomSpace,
      ),
      child: CustomButton(
        title: context.l10n.dmResetSelectedData,
        color: AppColors.error,
        onTap: isBusy ? null : () => _onResetPressed(context),
        child: isBusy
            ? const Center(
                child: SizedBox(
                  height: 24,
                  width: 24,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2.5,
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
