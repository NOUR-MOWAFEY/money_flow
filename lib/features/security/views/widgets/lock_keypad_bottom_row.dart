import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/security/views/widgets/lock_action_button.dart';
import 'package:money_flow/features/security/views/widgets/lock_key_button.dart';

/// Bottom row of the numeric keypad: biometric/clear action, '0', and backspace.
class LockKeypadBottomRow extends StatelessWidget {
  const LockKeypadBottomRow({
    super.key,
    required this.biometricEnabled,
    required this.onZeroTap,
    required this.onBackspace,
    required this.onClear,
    required this.onBiometric,
  });

  final bool biometricEnabled;
  final VoidCallback onZeroTap;
  final VoidCallback onBackspace;
  final VoidCallback onClear;
  final VoidCallback onBiometric;

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        if (biometricEnabled)
          LockActionButton(
            icon: Icons.fingerprint_rounded,
            iconSize: 32,
            iconColor: primaryColor,
            onTap: onBiometric,
          )
        else
          LockActionButton(label: context.l10n.secClear, onTap: onClear),
        LockKeyButton(digit: '0', onTap: onZeroTap),
        LockActionButton(icon: Icons.backspace_outlined, onTap: onBackspace),
      ],
    );
  }
}
