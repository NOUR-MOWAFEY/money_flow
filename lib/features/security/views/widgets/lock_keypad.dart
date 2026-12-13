import 'package:flutter/material.dart';
import 'package:money_flow/features/security/views/widgets/lock_key_button.dart';
import 'package:money_flow/features/security/views/widgets/lock_keypad_bottom_row.dart';

/// Numeric keypad used to enter the PIN, plus the bottom action row.
class LockKeypad extends StatelessWidget {
  const LockKeypad({
    super.key,
    required this.biometricEnabled,
    required this.onDigit,
    required this.onBackspace,
    required this.onClear,
    required this.onBiometric,
  });

  static const _digitRows = [
    ['1', '2', '3'],
    ['4', '5', '6'],
    ['7', '8', '9'],
  ];

  final bool biometricEnabled;
  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;
  final VoidCallback onClear;
  final VoidCallback onBiometric;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final row in _digitRows) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: row
                  .map((d) => LockKeyButton(digit: d, onTap: () => onDigit(d)))
                  .toList(),
            ),
            const SizedBox(height: 16),
          ],
          LockKeypadBottomRow(
            biometricEnabled: biometricEnabled,
            onZeroTap: () => onDigit('0'),
            onBackspace: onBackspace,
            onClear: onClear,
            onBiometric: onBiometric,
          ),
        ],
      ),
    );
  }
}
