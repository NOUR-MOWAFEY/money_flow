import 'package:flutter/material.dart';
import 'package:money_flow/core/utils/icon_resolver.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';

class EnvironmentBalanceItemInfo extends StatelessWidget {
  const EnvironmentBalanceItemInfo({
    super.key,
    required this.environment,
  });

  final EnvironmentModel environment;

  @override
  Widget build(BuildContext context) {
    final envColor = Color(environment.colorValue);
    final subtitle = environment.description.isNotEmpty
        ? environment.description
        : (environment.deductedFromMain
            ? 'Deducted from Main'
            : 'Not deducted from Main');

    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: envColor.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: envColor.withValues(alpha: 0.35),
            ),
          ),
          child: Icon(
            IconResolver.resolve(
              environment.iconCodePoint,
              fallback: Icons.layers_outlined,
            ),
            color: envColor,
            size: 22,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: CustomText(
                      environment.name,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                      maxLines: 1,
                    ),
                  ),
                  if (environment.isClosed) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const CustomText(
                        'Closed',
                        color: Colors.white60,
                        style: TextStyle(fontSize: 10, color: Colors.white60),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 3),
              CustomText(
                subtitle,
                color: Colors.white54,
                style: const TextStyle(fontSize: 12, color: Colors.white54),
                maxLines: 1,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
