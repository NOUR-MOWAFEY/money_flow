import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/active_count_badge.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class EnvironmentsSectionHeader extends StatelessWidget {
  const EnvironmentsSectionHeader({
    super.key,
    required this.activeCount,
    required this.onManage,
  });

  final int activeCount;
  final VoidCallback onManage;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            CustomText(
              context.l10n.homeEnvironments,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: palette.text,
              ),
            ),
            const SizedBox(width: 8),
            ActiveCountBadge(
              count: activeCount,
              color: palette.primary,
              showIcon: false,
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            ),
          ],
        ),
        TextButton.icon(
          onPressed: onManage,
          style: TextButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          icon: const Icon(Icons.tune_rounded, size: 16),
          label: Text(
            context.l10n.homeManage,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
