import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/reports/data/models/category_net_item.dart';
import 'package:money_flow/features/reports/data/models/report_period.dart';
import 'package:money_flow/features/reports/views/category_nets_view.dart';
import 'package:money_flow/features/reports/views/widgets/category_net_tile.dart';

class ReportsCategoryNetsCard extends StatelessWidget {
  const ReportsCategoryNetsCard({
    super.key,
    required this.items,
    required this.currency,
    required this.selectedPeriod,
  });

  final List<CategoryNetItem> items;
  final String currency;
  final ReportPeriod selectedPeriod;

  @override
  Widget build(BuildContext context) {
    final topThree = items.take(3).toList();
    final l10n = context.l10n;

    return Material(
      color: context.palette.surface,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CategoryNetsView(initialPeriod: selectedPeriod),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    l10n.reportsCategoryNets,
                    color: context.palette.text,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        context.localizeDigits(
                          l10n.reportsSeeAllCount(items.length),
                        ),
                        style: TextStyle(
                          fontSize: 12,
                          color: context.palette.textMuted,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: context.palette.textMuted,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (topThree.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Center(
                    child: CustomText(
                      l10n.reportsNoCategoryActivity,
                      color: context.palette.textMuted,
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: topThree.length,
                  separatorBuilder: (_, _) =>
                      Divider(height: 20, color: context.palette.divider),
                  itemBuilder: (_, index) => CategoryNetTile(
                    item: topThree[index],
                    currency: currency,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
