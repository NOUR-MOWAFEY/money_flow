import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_toggle_switch.dart';
import 'package:money_flow/features/security/data/security_constants.dart';

/// Card selector allowing the user to switch between 4-digit and 6-digit PINs.
class PinLengthTile extends StatelessWidget {
  const PinLengthTile({
    super.key,
    required this.pinLength,
    required this.isAppLockEnabled,
    required this.onChanged,
  });

  final int pinLength;
  final bool isAppLockEnabled;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final lengthLabel = SecurityConstants.pinLengthLabel(pinLength);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.black1,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withAlpha(10), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.black2,
                child: FaIcon(
                  FontAwesomeIcons.hashtag,
                  color: AppColors.icon,
                  size: 18,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomText(
                      'PIN Length',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    CustomText(
                      isAppLockEnabled
                          ? 'Using $lengthLabel PIN (verifies current PIN to switch)'
                          : 'Choose 4 or 6 digits for your PIN',
                      color: AppColors.grey,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          CustomToggleSwitch<int>(
            key: ValueKey(pinLength),
            current: pinLength,
            values: SecurityConstants.supportedPinLengths,
            itemLabelBuilder: (length) => '$length Digits',
            backgroundColor: AppColors.black2,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
