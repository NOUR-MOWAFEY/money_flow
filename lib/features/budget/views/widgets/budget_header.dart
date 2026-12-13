import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/view_header.dart';
import 'package:money_flow/features/budget/views/budget_history_view.dart';

class BudgetHeader extends StatelessWidget {
  const BudgetHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ViewHeader(
            title: context.l10n.budgetTitle,
            subtitle: context.l10n.budgetSubtitle,
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: AppDimensions.mainViewsTopSpace),
          child: IconButton(
            tooltip: context.l10n.budgetHistoryTooltip,
            style: IconButton.styleFrom(
              backgroundColor: context.palette.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(color: context.palette.subtleBorder),
              ),
            ),
            onPressed: () {
              Navigator.of(context, rootNavigator: true).push(
                MaterialPageRoute(builder: (_) => const BudgetHistoryView()),
              );
            },
            icon: Icon(Icons.history_rounded, color: context.palette.text),
          ),
        ),
      ],
    );
  }
}
