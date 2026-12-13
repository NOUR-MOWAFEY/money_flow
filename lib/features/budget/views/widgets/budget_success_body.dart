import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/budget/data/models/budget_limit_item.dart';
import 'package:money_flow/features/budget/views/edit_budget_view.dart';
import 'package:money_flow/features/budget/views/widgets/budget_limit_tile.dart';

class BudgetSuccessBody extends StatelessWidget {
  const BudgetSuccessBody({super.key, required this.items});

  final List<BudgetLimitItem> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return SliverToBoxAdapter(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height - 280,
          child: Center(
            child: CustomText(
              context.l10n.budgetEmptyMessage,
              style: TextStyle(fontSize: 15, color: context.palette.textMuted),
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    final rawCurrency = HiveService.getUserModel()?.defaultCurrency ?? 'EGP';
    final currency = context.localizedCurrency(rawCurrency);

    return SliverList.separated(
      itemCount: items.length,
      separatorBuilder: (_, _) => const SizedBox(height: 24),
      itemBuilder: (context, index) {
        final item = items[index];
        return BudgetLimitTile(
          item: item,
          currency: currency,
          onTap: () {
            Navigator.of(context, rootNavigator: true).push(
              MaterialPageRoute(
                builder: (context) => EditBudgetView(budget: item.budget),
              ),
            );
          },
        );
      },
    );
  }
}
