import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class SettleEnvironmentRemainderCheckbox extends StatelessWidget {
  const SettleEnvironmentRemainderCheckbox({
    super.key,
    required this.value,
    required this.currency,
    required this.remaining,
    required this.onChanged,
  });

  final bool value;
  final String currency;
  final double remaining;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      color: palette.surface,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => onChanged(!value),
        child: Container(
          padding: const EdgeInsets.only(top: 8, bottom: 8, right: 8, left: 2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: palette.subtleBorder),
          ),
          child: Row(
            children: [
              Checkbox(
                value: value,
                activeColor: context.palette.primary,
                onChanged: (val) => onChanged(val ?? true),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      'Return remaining $currency ${remaining.toStringAsFixed(2)} to Main Balance',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: context.palette.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    CustomText(
                      'Records an Income transaction so funds return to your balance',
                      style: TextStyle(
                        fontSize: 11,
                        color: context.palette.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
