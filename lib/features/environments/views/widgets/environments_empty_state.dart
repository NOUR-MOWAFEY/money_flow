import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/widgets/custom_empty_state.dart';

class EnvironmentsEmptyState extends StatelessWidget {
  const EnvironmentsEmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomEmptyState(
      icon: Icons.layers_outlined,
      iconSize: 42,
      iconColor: AppColors.primary,
      iconBackgroundColor: AppColors.primary.withValues(alpha: 0.15),
      iconContainerSize: 80,
      iconSpacing: 20,
      title: 'No Environments Yet',
      titleStyle: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      titleSpacing: 10,
      subtitle:
          'Tap the + button below to create isolated spaces for specific spending like home shopping, vacations, or projects.',
      subtitleStyle: const TextStyle(fontSize: 14, height: 1.4),
      subtitleColor: Colors.white60,
    );
  }
}
