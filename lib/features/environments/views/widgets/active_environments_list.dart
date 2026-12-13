import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/environments/views/widgets/environment_card.dart';
import 'package:sliver_tools/sliver_tools.dart';

class ActiveEnvironmentsList extends StatelessWidget {
  const ActiveEnvironmentsList({
    super.key,
    required this.activeEnvironments,
    required this.onTapEnvironment,
    this.onLongPressEnvironment,
  });

  final List<EnvironmentModel> activeEnvironments;
  final ValueChanged<String> onTapEnvironment;
  final ValueChanged<EnvironmentModel>? onLongPressEnvironment;

  @override
  Widget build(BuildContext context) {
    return MultiSliver(
      children: [
        SliverToBoxAdapter(
          child: CustomText(
            context.l10n.envActiveListHeader,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: context.palette.text,
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 12)),
        SliverList.separated(
          itemCount: activeEnvironments.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final env = activeEnvironments[index];
            return EnvironmentCard(
              environment: env,
              onTap: () => onTapEnvironment(env.id),
              onLongPress: onLongPressEnvironment != null
                  ? () => onLongPressEnvironment!(env)
                  : null,
            );
          },
        ),
      ],
    );
  }
}
