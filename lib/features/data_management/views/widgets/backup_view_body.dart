import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/notice_card.dart';
import 'package:money_flow/features/data_management/view_model/backup_cubit/backup_cubit.dart';
import 'package:money_flow/features/data_management/views/widgets/backup_checklist.dart';

class BackupViewBody extends StatelessWidget {
  const BackupViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<BackupCubit, BackupState>(
      listener: (context, state) {
        if (state is BackupSaveSuccess) {
          ShowToastification.success(context, l10n.dmBackupSavedToast);
        } else if (state is BackupExportSuccess) {
          ShowToastification.success(context, l10n.dmBackupSharedToast);
        } else if (state is BackupExportFailure) {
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
              l10n.dmWhatToBackup,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const BackupChecklist(),
            const SizedBox(height: 24),
            NoticeCard(
              icon: Icons.shield_outlined,
              title: l10n.dmSafeOffline,
              description: l10n.dmBackupSafeDesc,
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
