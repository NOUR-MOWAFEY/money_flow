import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class NoActiveEnvironmentsCard extends StatelessWidget {
  const NoActiveEnvironmentsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: const EdgeInsets.all(28),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.subtleBorder),
      ),
      child: Column(
        children: [
          Icon(
            Icons.layers_clear_outlined,
            size: 40,
            color: context.palette.textSubtle,
          ),
          const SizedBox(height: 12),
          CustomText(
            context.l10n.homeNoActiveEnvironments,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: context.palette.text,
            ),
          ),
          const SizedBox(height: 6),
          CustomText(
            context.l10n.envNoActiveCardDesc,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: context.palette.textMuted,
            ),
          ),
        ],
      ),
    );
  }
}
