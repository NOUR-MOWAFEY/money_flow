import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/core/widgets/custom_button.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/data_management/data/models/backup_payload.dart';
import 'package:money_flow/features/data_management/data/models/backup_type.dart';
import 'package:money_flow/features/data_management/data/models/restore_mode.dart';
import 'package:money_flow/features/data_management/view_model/restore_cubit/restore_cubit.dart';
import 'package:money_flow/features/data_management/views/widgets/restore_checklist.dart';
import 'package:money_flow/features/data_management/views/widgets/restore_confirm_dialog.dart';
import 'package:money_flow/features/data_management/views/widgets/restore_file_header.dart';
import 'package:money_flow/features/data_management/views/widgets/restore_mode_selector.dart';

class RestoreContentView extends StatelessWidget {
  const RestoreContentView({super.key});

  ({
    BackupDataPayload payload,
    Set<BackupType> selectedTypes,
    RestoreMode mode,
    bool isBusy,
  }) _resolveStateData(RestoreState state) {
    if (state is RestoreFileLoaded) {
      return (
        payload: state.payload,
        selectedTypes: state.selectedTypes,
        mode: state.mode,
        isBusy: false,
      );
    }
    if (state is RestoreInProgress) {
      return (
        payload: state.payload,
        selectedTypes: state.selectedTypes,
        mode: state.mode,
        isBusy: true,
      );
    }
    final payload = (state as RestoreFailure).payload!;
    return (
      payload: payload,
      selectedTypes: Set.from(payload.availableTypes),
      mode: RestoreMode.merge,
      isBusy: false,
    );
  }

  void _onRestorePressed(
    BuildContext context,
    RestoreCubit cubit,
    BackupDataPayload payload,
    Set<BackupType> selectedTypes,
    RestoreMode mode,
  ) {
    if (selectedTypes.isEmpty) {
      ShowToastification.warning(
        context,
        context.l10n.dmSelectAtLeastOneRestore,
      );
      return;
    }

    final totalSelected = selectedTypes.fold<int>(
      0,
      (sum, type) => sum + payload.countFor(type),
    );

    RestoreConfirmDialog.show(
      context,
      mode: mode,
      itemCount: totalSelected,
      onConfirm: cubit.restoreSelectedData,
    );
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<RestoreCubit>();
    final data = _resolveStateData(context.watch<RestoreCubit>().state);
    final l10n = context.l10n;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.viewPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: AppDimensions.topSpace),
          RestoreFileHeader(
            payload: data.payload,
            onChangeFile: cubit.pickFile,
            isBusy: data.isBusy,
          ),
          const SizedBox(height: 24),
          CustomText(
            l10n.dmWhatToRestore,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          RestoreChecklist(
            payload: data.payload,
            selectedTypes: data.selectedTypes,
            onToggleSelectAll: data.isBusy ? (_) {} : cubit.toggleSelectAll,
            onToggleItem: data.isBusy ? (type, value) {} : cubit.toggleItem,
          ),
          const SizedBox(height: 24),
          RestoreModeSelector(
            currentMode: data.mode,
            onModeChanged: cubit.setRestoreMode,
            isBusy: data.isBusy,
          ),
          const SizedBox(height: 32),
          CustomButton(
            title: l10n.dmRestoreSelectedData,
            color: data.mode == RestoreMode.replace
                ? AppColors.error
                : context.palette.primary,
            onTap: data.isBusy
                ? null
                : () => _onRestorePressed(
                      context,
                      cubit,
                      data.payload,
                      data.selectedTypes,
                      data.mode,
                    ),
            child: data.isBusy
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
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
