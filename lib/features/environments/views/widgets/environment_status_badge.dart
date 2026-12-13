import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class EnvironmentStatusBadge extends StatelessWidget {
  const EnvironmentStatusBadge({
    super.key,
    required this.isClosed,
  });

  final bool isClosed;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: isClosed
            ? palette.subtleFill
            : const Color(0xFF4CAF50).withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
      ),
      child: CustomText(
        isClosed ? context.l10n.envClosed : context.l10n.envStatusActive,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: isClosed ? palette.textMuted : const Color(0xFF4CAF50),
        ),
      ),
    );
  }
}
