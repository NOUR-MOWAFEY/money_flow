import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_empty_state.dart';

class ClosedEnvironmentsEmptyState extends StatelessWidget {
  const ClosedEnvironmentsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return CustomEmptyState(
      icon: Icons.history_rounded,
      iconSize: 36,
      iconColor: palette.textSubtle,
      iconBackgroundColor: palette.surface,
      iconBorderColor: palette.subtleBorder,
      title: 'No Closed Environments',
      titleStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      titleSpacing: 6,
      subtitle: 'Environments you settle or close will appear here.',
    );
  }
}
