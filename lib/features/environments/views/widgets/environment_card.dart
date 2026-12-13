import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_progress_bar.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/environments/views/widgets/environment_card_balance_row.dart';
import 'package:money_flow/features/environments/views/widgets/environment_card_header.dart';

class EnvironmentCard extends StatelessWidget {
  const EnvironmentCard({
    super.key,
    required this.environment,
    required this.onTap,
    this.onLongPress,
  });

  final EnvironmentModel environment;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final currency = context.localizedCurrency(
      HiveService.getUserModel()?.defaultCurrency ?? 'EGP',
    );
    final cardColor = Color(environment.colorValue);
    final isClosed = environment.isClosed;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isClosed
                  ? palette.subtleBorder
                  : cardColor.withValues(alpha: 0.35),
              width: 1.2,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              EnvironmentCardHeader(environment: environment),
              const SizedBox(height: 16),
              EnvironmentCardBalanceRow(
                currency: currency,
                currentBalance: environment.currentBalance,
                initialAmount: environment.initialAmount,
                isClosed: isClosed,
              ),
              const SizedBox(height: 12),
              CustomProgressBar(
                progress: environment.progress,
                color: isClosed ? palette.textSubtle : cardColor,
                height: 6,
                borderRadius: 8,
                backgroundColor: palette.subtleFill,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
