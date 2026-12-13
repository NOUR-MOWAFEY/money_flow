import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/home/views/widgets/environment_balance_item_header.dart';
import 'package:money_flow/features/home/views/widgets/environment_balance_progress_bar.dart';

class EnvironmentBalanceItemCard extends StatelessWidget {
  const EnvironmentBalanceItemCard({
    super.key,
    required this.environment,
    required this.currency,
    required this.isHidden,
    required this.onTap,
  });

  final EnvironmentModel environment;
  final String currency;
  final bool isHidden;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final envColor = Color(environment.colorValue);
    final isClosed = environment.isClosed;

    final spentText = isHidden
        ? context.formatCurrency(currency, '••••••')
        : context.formatCurrency(
            currency,
            environment.spentAmount.toStringAsFixed(2),
          );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isClosed
                  ? palette.subtleBorder
                  : envColor.withValues(alpha: 0.28),
              width: 1.1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EnvironmentBalanceItemHeader(
                environment: environment,
                currency: currency,
                isHidden: isHidden,
              ),
              const SizedBox(height: 12),
              EnvironmentBalanceProgressBar(
                progress: environment.progress,
                spentText: spentText,
                envColor: envColor,
                isClosed: isClosed,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
