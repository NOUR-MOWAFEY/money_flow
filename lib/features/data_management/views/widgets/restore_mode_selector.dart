import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/data_management/data/models/restore_mode.dart';
import 'package:money_flow/features/data_management/views/widgets/restore_mode_option_tile.dart';

class RestoreModeSelector extends StatelessWidget {
  final RestoreMode currentMode;
  final ValueChanged<RestoreMode> onModeChanged;
  final bool isBusy;

  const RestoreModeSelector({
    super.key,
    required this.currentMode,
    required this.onModeChanged,
    this.isBusy = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          l10n.dmRestoreMode,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        RestoreModeOptionTile(
          title: l10n.dmRestoreMergeTitle,
          subtitle: l10n.dmRestoreMergeDesc,
          icon: Icons.merge_type_rounded,
          isSelected: currentMode == RestoreMode.merge,
          isBusy: isBusy,
          onTap: () => onModeChanged(RestoreMode.merge),
        ),
        const SizedBox(height: 10),
        RestoreModeOptionTile(
          title: l10n.dmRestoreReplaceTitle,
          subtitle: l10n.dmRestoreReplaceDesc,
          icon: Icons.swap_horiz_rounded,
          isSelected: currentMode == RestoreMode.replace,
          isDestructive: true,
          isBusy: isBusy,
          onTap: () => onModeChanged(RestoreMode.replace),
        ),
      ],
    );
  }
}
