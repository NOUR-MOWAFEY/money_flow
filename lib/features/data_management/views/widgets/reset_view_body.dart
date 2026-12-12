import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/notice_card.dart';
import 'package:money_flow/features/data_management/view_model/reset_cubit/reset_cubit.dart';
import 'package:money_flow/features/data_management/views/widgets/reset_checklist.dart';

class ResetViewBody extends StatelessWidget {
  const ResetViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ResetCubit, ResetState>(
      listener: (context, state) {
        if (state is ResetSuccess) {
          ShowToastification.success(
            context,
            'Successfully deleted ${state.deletedCount} records.',
          );
          Navigator.pop(context);
        } else if (state is ResetFailure) {
          ShowToastification.failure(context, state.errorMessage);
        }
      },
      child: const SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: AppDimensions.viewPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: AppDimensions.topSpace),
            CustomText(
              'What do you want to reset?',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 12),
            ResetChecklist(),
            SizedBox(height: 24),
            NoticeCard(
              icon: Icons.warning_amber_rounded,
              accentColor: AppColors.error,
              title: 'Permanent Action',
              description: 'Deleted data cannot be recovered. We strongly recommend exporting a backup before resetting.',
            ),
            SizedBox(height: AppDimensions.viewBottomSpaceWithFlaotingbutton),
          ],
        ),
      ),
    );
  }
}
