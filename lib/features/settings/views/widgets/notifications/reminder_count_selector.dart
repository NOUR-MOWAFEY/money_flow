import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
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
    final primary = Theme.of(context).primaryColor;

    return Row(
      children: List.generate(ReminderSettings.maxCount, (index) {
        final count = index + ReminderSettings.minCount;
        final isSelected = count == selectedCount;

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              right: count == ReminderSettings.maxCount ? 0 : 8,
            ),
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
                      : AppColors.black2,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected
                        ? primary
                        : Colors.white.withValues(alpha: 0.08),
                    width: isSelected ? 1.5 : 1,
                  ),
                ),
                child: CustomText(
                  '$count',
                  color: isSelected ? primary : Colors.white70,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                    color: isSelected ? primary : Colors.white70,
                  ),
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
