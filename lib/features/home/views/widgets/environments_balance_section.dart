import 'package:flutter/material.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/home/views/widgets/closed_environments_collapsible_list.dart';
import 'package:money_flow/features/home/views/widgets/environment_balance_item_card.dart';
import 'package:money_flow/features/home/views/widgets/environments_section_header.dart';
import 'package:money_flow/features/home/views/widgets/no_environments_card.dart';
import 'package:sliver_tools/sliver_tools.dart';

class EnvironmentsBalanceSection extends StatelessWidget {
  const EnvironmentsBalanceSection({
    super.key,
    required this.environments,
    required this.currency,
    required this.isHidden,
    required this.onTapEnvironment,
    required this.onManageEnvironments,
    required this.onCreateEnvironment,
  });

  final List<EnvironmentModel> environments;
  final String currency;
  final bool isHidden;
  final void Function(String id) onTapEnvironment;
  final VoidCallback onManageEnvironments;
  final VoidCallback onCreateEnvironment;

  @override
  Widget build(BuildContext context) {
    final activeEnvironments = <EnvironmentModel>[];
    final closedEnvironments = <EnvironmentModel>[];
    for (final env in environments) {
      if (env.isClosed) {
        closedEnvironments.add(env);
      } else {
        activeEnvironments.add(env);
      }
    }

    return MultiSliver(
      children: [
        SliverToBoxAdapter(
          child: EnvironmentsSectionHeader(
            activeCount: activeEnvironments.length,
            onManage: onManageEnvironments,
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 12)),
        if (activeEnvironments.isEmpty)
          SliverToBoxAdapter(
            child: NoEnvironmentsCard(
              onCreateEnvironment: onCreateEnvironment,
            ),
          )
        else
          SliverList.separated(
            itemCount: activeEnvironments.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final env = activeEnvironments[index];
              return EnvironmentBalanceItemCard(
                environment: env,
                currency: currency,
                isHidden: isHidden,
                onTap: () => onTapEnvironment(env.id),
              );
            },
          ),
        ClosedEnvironmentsCollapsibleList(
          closedEnvironments: closedEnvironments,
          currency: currency,
          isHidden: isHidden,
          onTapEnvironment: onTapEnvironment,
        ),
      ],
    );
  }
}
