import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/date_formatter.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class TransactionsHistoryDateHeader extends StatelessWidget {
  const TransactionsHistoryDateHeader({
    super.key,
    required this.date,
    required this.dayTotal,
  });

  final DateTime date;
  final double dayTotal;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final checkDate = DateTime(date.year, date.month, date.day);

    String label;
    if (checkDate.isAtSameMomentAs(today)) {
      label = context.l10n.commonToday;
    } else if (checkDate.isAtSameMomentAs(yesterday)) {
      label = context.l10n.commonYesterday;
    } else {
      label = DateFormatter.fullDate(date);
    }

    return Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8, left: 4, right: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          CustomText(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: context.palette.textSecondary,
            ),
          ),
          CustomText(
            '${dayTotal >= 0 ? '+' : ''}${dayTotal.toStringAsFixed(2)}',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: dayTotal >= 0 ? Colors.green : Colors.red,
            ),
          ),
        ],
      ),
    );
  }
}
