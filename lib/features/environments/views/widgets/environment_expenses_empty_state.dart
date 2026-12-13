import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_empty_state.dart';

class EnvironmentExpensesEmptyState extends StatelessWidget {
  const EnvironmentExpensesEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return CustomEmptyState(
      icon: Icons.receipt_long_outlined,
      iconSize: 36,
      iconColor: palette.textSubtle,
      iconSpacing: 8,
      subtitle: context.l10n.envNoExpensesRecorded,
      subtitleStyle: const TextStyle(fontSize: 14),
      subtitleColor: palette.textMuted,
      padding: const EdgeInsets.symmetric(vertical: 80),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      wrapInCenter: false,
    );
  }
}
