import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/notice_card.dart';
import 'package:money_flow/features/data_management/view_model/reset_cubit/reset_cubit.dart';
import 'package:money_flow/features/data_management/views/widgets/reset_checklist.dart';

class ResetViewBody extends StatelessWidget {
  const ResetViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<ResetCubit, ResetState>(
      listener: (context, state) {
        if (state is ResetSuccess) {
          ShowToastification.success(
            context,
            l10n.dmResetSuccessToast(state.deletedCount),
          );
          Navigator.pop(context);
        } else if (state is ResetFailure) {
          ShowToastification.failure(context, state.errorMessage);
        }
      },
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.viewPadding,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppDimensions.topSpace),
            CustomText(
              l10n.dmWhatToReset,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const ResetChecklist(),
            const SizedBox(height: 24),
            NoticeCard(
              icon: Icons.warning_amber_rounded,
              accentColor: AppColors.error,
              title: l10n.dmPermanentAction,
              description: l10n.dmPermanentActionDesc,
            ),
            const SizedBox(
              height: AppDimensions.viewBottomSpaceWithFlaotingbutton,
            ),
          ],
        ),
      ),
    );
  }
}
