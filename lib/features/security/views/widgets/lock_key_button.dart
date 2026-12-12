import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

/// A single circular digit button (0-9).
class LockKeyButton extends StatelessWidget {
  const LockKeyButton({super.key, required this.digit, required this.onTap});

  final String digit;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Material(
      shape: CircleBorder(
        side: BorderSide(color: palette.subtleBorder, width: 1),
      ),
      color: palette.surface,
      child: InkWell(
        customBorder: const CircleBorder(),
        splashColor: palette.transparentPrimary,
        onTap: onTap,
        child: SizedBox(
          width: 85,
          height: 85,
          child: Center(
            child: CustomText(
              digit,
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w600,
                color: palette.text,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
