import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class NoEnvironmentsCard extends StatelessWidget {
  const NoEnvironmentsCard({
    super.key,
    required this.onCreateEnvironment,
  });

  final VoidCallback onCreateEnvironment;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: palette.subtleBorder,
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: palette.subtleFill,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.layers_outlined,
              size: 28,
              color: palette.textSubtle,
            ),
          ),
          const SizedBox(height: 12),
          CustomText(
            'No Active Environments',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: palette.textSecondary,
            ),
          ),
          const SizedBox(height: 6),
          CustomText(
            'Set aside and isolate money for trips, events, or specific budgets.',
            style: TextStyle(
              fontSize: 12,
              color: palette.textSubtle,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: onCreateEnvironment,
            icon: const Icon(Icons.add_rounded, size: 18),
            label: const Text('Create Environment'),
            style: ElevatedButton.styleFrom(
              backgroundColor: palette.primary,
              foregroundColor: palette.onPrimary,
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 10,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
