import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/utils/icon_resolver.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/environments/views/widgets/environment_status_badge.dart';

class EnvironmentCardHeader extends StatelessWidget {
  const EnvironmentCardHeader({
    super.key,
    required this.environment,
  });

  final EnvironmentModel environment;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final cardColor = Color(environment.colorValue);
    final isClosed = environment.isClosed;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: cardColor.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            IconResolver.resolve(
              environment.iconCodePoint,
              fallback: Icons.layers_outlined,
            ),
            color: cardColor,
            size: 24,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                environment.name,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: isClosed ? palette.textMuted : palette.text,
                  decoration: isClosed ? TextDecoration.lineThrough : null,
                  overflow: TextOverflow.ellipsis,
                ),
                maxLines: 1,
              ),
              if (environment.description.isNotEmpty) ...[
                const SizedBox(height: 4),
                CustomText(
                  environment.description,
                  style: TextStyle(
                    fontSize: 12,
                    color: palette.textMuted,
                    overflow: TextOverflow.ellipsis,
                  ),
                  maxLines: 1,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: 8),
        EnvironmentStatusBadge(isClosed: isClosed),
      ],
    );
  }
}
