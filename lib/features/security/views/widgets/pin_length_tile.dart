import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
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
    final l10n = context.l10n;
    final palette = context.palette;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.subtleBorder, width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: palette.surfaceElevated,
                child: FaIcon(
                  FontAwesomeIcons.hashtag,
                  color: palette.icon,
                  size: 18,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      l10n.secPinLength,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 4),
                    CustomText(
                      isAppLockEnabled
                          ? l10n.secPinLengthActive(lengthLabel)
                          : l10n.secPinLengthInactive,
                      color: palette.textMuted,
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
            itemLabelBuilder: (length) => l10n.secDigitsCount(length),
            backgroundColor: palette.surfaceElevated,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
