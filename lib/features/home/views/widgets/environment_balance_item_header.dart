import 'package:flutter/material.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/home/views/widgets/environment_balance_item_amount.dart';
import 'package:money_flow/features/home/views/widgets/environment_balance_item_info.dart';

class EnvironmentBalanceItemHeader extends StatelessWidget {
  const EnvironmentBalanceItemHeader({
    super.key,
    required this.environment,
    required this.currency,
    required this.isHidden,
  });

  final EnvironmentModel environment;
  final String currency;
  final bool isHidden;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(child: EnvironmentBalanceItemInfo(environment: environment)),
        const SizedBox(width: 10),
        EnvironmentBalanceItemAmount(
          currentBalance: environment.currentBalance,
          initialAmount: environment.initialAmount,
          currency: currency,
          isHidden: isHidden,
          isClosed: environment.isClosed,
        ),
        const SizedBox(width: 4),
        const Icon(
          Icons.chevron_right_rounded,
          size: 18,
          color: Colors.white38,
        ),
      ],
    );
  }
}
