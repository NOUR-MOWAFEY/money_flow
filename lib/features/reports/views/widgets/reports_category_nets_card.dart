import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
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

    return Material(
      color: AppColors.black1,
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
                  const CustomText(
                    'Category Nets',
                    color: AppColors.text,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      Text(
                        'See all (${items.length})',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.white60,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(width: 2),
                      const Icon(
                        Icons.chevron_right_rounded,
                        size: 18,
                        color: Colors.white60,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (topThree.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Center(
                    child: CustomText(
                      'No category activity for this period',
                      color: Colors.white54,
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: topThree.length,
                  separatorBuilder: (_, _) =>
                      const Divider(height: 20, color: AppColors.divider),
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
