import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class SettleEnvironmentDialogHeader extends StatelessWidget {
  const SettleEnvironmentDialogHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(
          Icons.check_circle_outline_rounded,
          size: 70,
          color: Colors.green,
        ),
        const SizedBox(height: 8),
        CustomText(
          context.l10n.envSettleCloseHeader,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
