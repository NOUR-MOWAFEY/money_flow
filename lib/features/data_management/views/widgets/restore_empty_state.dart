import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/notice_card.dart';
import 'package:money_flow/features/data_management/view_model/restore_cubit/restore_cubit.dart';
import 'package:money_flow/features/data_management/views/widgets/restore_file_picker_card.dart';

class RestoreEmptyState extends StatelessWidget {
  const RestoreEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RestoreCubit>();
    final l10n = context.l10n;
    final isLoadingFile = context.select<RestoreCubit, bool>(
      (c) => c.state is RestoreFileLoading,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.viewPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppDimensions.topSpace),
          CustomText(
            l10n.dmRestoreFromBackup,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          CustomText(
            l10n.dmRestoreIntro,
            style: TextStyle(
              fontSize: 13,
              color: context.palette.text.withAlpha(150),
              height: 1.4,
            ),
          ),
          const SizedBox(height: 20),
          RestoreFilePickerCard(
            onTap: cubit.pickFile,
            isLoading: isLoadingFile,
          ),
          const SizedBox(height: 24),
          NoticeCard(
            icon: Icons.shield_outlined,
            title: l10n.dmSafeOffline,
            description: l10n.dmRestoreSafeDesc,
          ),
          const SizedBox(height: 16),
          NoticeCard(
            icon: Icons.info_outline,
            title: l10n.dmRestoreFlexibleTitle,
            description: l10n.dmRestoreFlexibleDesc,
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
