import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_switch.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class CreateEnvironmentDeductSwitch extends StatelessWidget {
  const CreateEnvironmentDeductSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: palette.subtleBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'Deduct from Main Balance',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: context.palette.text,
                        ),
                      ),
                      const SizedBox(height: 4),
                      CustomText(
                        value
                            ? 'Allocates this amount by recording a main transaction expense so it cannot be spent elsewhere.'
                            : 'Initializes the environment directly without touching your main balance.',
                        style: TextStyle(
                          fontSize: 12,
                          color: context.palette.textMuted,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 6),

                CustomSwitch(
                  value: value,
                  onChanged: onChanged,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
