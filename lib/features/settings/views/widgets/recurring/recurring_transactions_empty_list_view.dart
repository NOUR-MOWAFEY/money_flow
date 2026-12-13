import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_empty_state.dart';

class RecurringTransactionsEmptyListView extends StatelessWidget {
  const RecurringTransactionsEmptyListView({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return CustomEmptyState(
      icon: Icons.repeat_rounded,
      iconSize: 64,
      iconColor: AppColors.grey,
      title: l10n.recurringEmptyTitle,
      subtitle: l10n.recurringEmptySubtitle,
      subtitleColor: AppColors.grey,
      padding: const EdgeInsets.all(32.0),
    );
  }
}
