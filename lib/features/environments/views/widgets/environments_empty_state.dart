import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_empty_state.dart';

class EnvironmentsEmptyState extends StatelessWidget {
  const EnvironmentsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    return CustomEmptyState(
      icon: Icons.layers_outlined,
      iconSize: 42,
      iconColor: palette.primary,
      iconBackgroundColor: palette.primary.withValues(alpha: 0.15),
      iconContainerSize: 80,
      iconSpacing: 20,
      title: l10n.envEmptyTitle,
      titleStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      titleSpacing: 10,
      subtitle: l10n.envEmptySubtitle,
      subtitleStyle: const TextStyle(fontSize: 14, height: 1.4),
      subtitleColor: palette.textMuted,
    );
  }
}
