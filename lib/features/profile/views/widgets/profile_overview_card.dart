import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class ProfileOverviewCard extends StatelessWidget {
  const ProfileOverviewCard({super.key});

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final transactionsCount = HiveService.instance.transactionCount;
    final budgetsCount = HiveService.instance.budgetCount;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: palette.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: palette.subtleBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.shield_outlined, size: 18, color: palette.primary),
              const SizedBox(width: 8),
              CustomText(
                l10n.profileAccountStorage,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: palette.text,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Divider(color: palette.divider, height: 1),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _InfoMetric(
                label: l10n.profileTransactions,
                value: transactionsCount.toString(),
                icon: Icons.receipt_long_rounded,
              ),
              Container(width: 1, height: 36, color: palette.divider),
              _InfoMetric(
                label: l10n.profileBudgets,
                value: budgetsCount.toString(),
                icon: Icons.pie_chart_outline_rounded,
              ),
              Container(width: 1, height: 36, color: palette.divider),
              _InfoMetric(
                label: l10n.profileStorage,
                value: l10n.profileStorageLocalHive,
                icon: Icons.storage_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoMetric extends StatelessWidget {
  const _InfoMetric({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Column(
      children: [
        Icon(icon, size: 20, color: palette.textMuted),
        const SizedBox(height: 6),
        CustomText(
          value,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: palette.text,
          ),
        ),
        const SizedBox(height: 2),
        CustomText(
          label,
          style: TextStyle(fontSize: 11, color: palette.textSubtle),
        ),
      ],
    );
  }
}
