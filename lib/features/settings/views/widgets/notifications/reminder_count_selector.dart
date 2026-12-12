import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';

class ReminderCountSelector extends StatelessWidget {
  const ReminderCountSelector({
    super.key,
    required this.selectedCount,
    required this.onCountSelected,
  });

  final int selectedCount;
  final ValueChanged<int> onCountSelected;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final primary = palette.primary;

    return Row(
      spacing: 8,
      children: List.generate(ReminderSettings.maxCount, (index) {
        final count = index + ReminderSettings.minCount;
        final isSelected = count == selectedCount;

        return Expanded(
          child: InkWell(
            onTap: () => onCountSelected(count),
            borderRadius: BorderRadius.circular(12),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected
                    ? primary.withValues(alpha: 0.22)
                    : palette.surfaceElevated,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected ? primary : palette.subtleBorder,
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: CustomText(
                '$count',
                color: isSelected ? primary : palette.textSecondary,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  color: isSelected ? primary : palette.textSecondary,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
