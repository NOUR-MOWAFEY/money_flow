import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/home/views/total_balance_view.dart';
import 'package:money_flow/features/home/views/widgets/current_balance_text.dart';
import 'package:money_flow/features/transactions/view_models/transactions_cubit/transactions_cubit.dart';

class HomeViewAppBar extends StatelessWidget {
  const HomeViewAppBar({super.key});

  void _openTotalBalance(BuildContext context) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).push(MaterialPageRoute(builder: (_) => const TotalBalanceView()));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Tooltip(
      message: l10n.homeViewTotalBalanceTooltip,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _openTotalBalance(context),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.bottomStart,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CustomText(
                    l10n.homeCurrentBalance,
                    style: TextStyle(
                      fontSize: 14,
                      color: context.palette.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 16,
                    color: context.palette.textSecondary,
                  ),
                ],
              ),

              BlocBuilder<TransactionsCubit, TransactionsState>(
                buildWhen: (prev, curr) {
                  if (prev.runtimeType != curr.runtimeType) return true;
                  if (prev is TransactionsSuccess &&
                      curr is TransactionsSuccess) {
                    return prev.balance != curr.balance;
                  }
                  return false;
                },
                builder: (context, state) {
                  if (state is TransactionsSuccess) {
                    return CurrentBalanceText(balance: state.balance);
                  } else if (state is TransactionsFailure) {
                    return CurrentBalanceText(
                      text: l10n.homeFailedLoadBalance,
                    );
                  }
                  return CurrentBalanceText(text: l10n.homeLoadingBalance);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
