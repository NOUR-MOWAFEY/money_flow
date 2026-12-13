import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/show_confirmation_dialog.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/core/widgets/animations/dialog_open_animation.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/environments/view_models/environment_details_cubit/environment_details_cubit.dart';
import 'package:money_flow/features/environments/view_models/environments_cubit/environments_cubit.dart';
import 'package:money_flow/features/environments/views/widgets/settle_environment_dialog.dart';
import 'package:money_flow/features/environments/views/widgets/top_up_bottom_sheet.dart';

abstract class EnvironmentDetailsDialogHelper {
  static void showTopUp(BuildContext context) {
    final cubit = context.read<EnvironmentDetailsCubit>();
    final l10n = context.l10n;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => TopUpBottomSheet(
        onTopUp: (amount, deductFromMain) {
          cubit.topUp(amount: amount, deductFromMainBalance: deductFromMain);
          ShowToastification.success(context, l10n.envFundsAddedToast);
        },
      ),
    );
  }

  static void showSettle(BuildContext context, EnvironmentModel environment) {
    final envsCubit = context.read<EnvironmentsCubit>();
    final l10n = context.l10n;
    showDialog(
      context: context,
      builder: (_) => DialogOpenAnimation(
        child: SettleEnvironmentDialog(
          environment: environment,
          onConfirm: (returnRemainder) {
            envsCubit.settleAndCloseEnvironment(
              environment: environment,
              returnRemainderToMain: returnRemainder,
            );
            ShowToastification.success(
              context,
              l10n.envCompletedToast(environment.name),
            );
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }

  static void showDelete(BuildContext context, EnvironmentModel environment) {
    final envsCubit = context.read<EnvironmentsCubit>();
    final l10n = context.l10n;
    ShowConfirmationDialog.show(
      context,
      title: l10n.envDeleteEnvironment,
      description: l10n.envDeleteConfirmDesc(environment.name),
      confirmTitle: l10n.commonDelete,
      cancelTitle: l10n.commonCancel,
      onConfirm: () {
        envsCubit.deleteEnvironment(environment);
        ShowToastification.success(context, l10n.envDeletedToast);
        Navigator.of(context).pop();
      },
    );
  }
}
