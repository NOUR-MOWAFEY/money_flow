import 'package:flutter/material.dart';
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomText(
          'Restore Mode',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        RestoreModeOptionTile(
          title: 'Merge with Existing Data',
          subtitle:
              'Keep current data and add records from backup without deleting anything.',
          icon: Icons.merge_type_rounded,
          isSelected: currentMode == RestoreMode.merge,
          isBusy: isBusy,
          onTap: () => onModeChanged(RestoreMode.merge),
        ),
        const SizedBox(height: 10),
        RestoreModeOptionTile(
          title: 'Replace Existing Data',
          subtitle:
              'Erase current records for selected types and replace them with backup items.',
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
