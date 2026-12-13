import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/data_management/data/models/backup_payload.dart';
import 'package:money_flow/features/data_management/data/models/backup_type.dart';
import 'package:money_flow/features/data_management/views/widgets/check_list_tile.dart';

class RestoreChecklist extends StatelessWidget {
  final BackupDataPayload payload;
  final Set<BackupType> selectedTypes;
  final ValueChanged<bool?> onToggleSelectAll;
  final void Function(BackupType type, bool? value) onToggleItem;

  const RestoreChecklist({
    super.key,
    required this.payload,
    required this.selectedTypes,
    required this.onToggleSelectAll,
    required this.onToggleItem,
  });

  bool get _allSelected => selectedTypes.length == payload.availableTypes.length;

  bool get _noneSelected => selectedTypes.isEmpty;

  bool? get _selectAllValue {
    if (_allSelected) return true;
    if (_noneSelected) return false;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    return Column(
      children: [
        ChecklistTile(
          value: _selectAllValue,
          tristate: true,
          onChanged: onToggleSelectAll,
          title: l10n.dmSelectAll,
          titleStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
        const Divider(height: 8, indent: 8, endIndent: 8),
        ...payload.availableTypes.map((type) {
          final isSelected = selectedTypes.contains(type);
          final count = payload.countFor(type);

          return ChecklistTile(
            value: isSelected,
            onChanged: (value) => onToggleItem(type, value),
            title: type.localizedTitle(l10n),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
              decoration: BoxDecoration(
                color: isSelected
                    ? palette.primary.withAlpha(35)
                    : palette.subtleFill,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                context.localizeDigits('$count'),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: isSelected ? palette.primary : palette.textMuted,
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}
