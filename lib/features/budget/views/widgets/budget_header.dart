import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/widgets/view_header.dart';
import 'package:money_flow/features/budget/views/budget_history_view.dart';

class BudgetHeader extends StatelessWidget {
  const BudgetHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Expanded(
          child: ViewHeader(
            title: 'Budget',
            subtitle: 'Set spending limits and track your progress',
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(top: AppDimensions.mainViewsTopSpace),
          child: IconButton(
            tooltip: 'Budget History',
            style: IconButton.styleFrom(
              backgroundColor: AppColors.black1,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Colors.white10),
              ),
            ),
            onPressed: () {
              Navigator.of(context, rootNavigator: true).push(
                MaterialPageRoute(builder: (_) => const BudgetHistoryView()),
              );
            },
            icon: const Icon(Icons.history_rounded, color: AppColors.text),
          ),
        ),
      ],
    );
  }
}
