import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/environments/views/environments_view.dart';
import 'package:money_flow/features/home/view_models/balance_visibility_cubit/balance_visibility_cubit.dart';
import 'package:money_flow/features/home/views/widgets/greeting_header_action_button.dart';

class GreetingHeaderActions extends StatelessWidget {
  const GreetingHeaderActions({super.key});

  void _openEnvironments(BuildContext context) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).push(MaterialPageRoute(builder: (_) => const EnvironmentsView()));
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        BlocBuilder<BalanceVisibilityCubit, bool>(
          builder: (context, isHidden) {
            return GreetingHeaderActionButton(
              icon: isHidden
                  ? Icons.visibility_off_outlined
                  : Icons.visibility_outlined,
              tooltip: isHidden
                  ? context.l10n.homeShowBalance
                  : context.l10n.homeHideBalance,
              isActive: isHidden,
              onTap: () => context.read<BalanceVisibilityCubit>().toggle(),
            );
          },
        ),
        const SizedBox(width: 8),
        GreetingHeaderActionButton(
          icon: Icons.layers_outlined,
          tooltip: context.l10n.homeEnvironments,
          onTap: () => _openEnvironments(context),
        ),
      ],
    );
  }
}
