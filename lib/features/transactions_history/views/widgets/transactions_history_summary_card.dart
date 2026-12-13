import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/stat_metric_item.dart';

class TransactionsHistorySummaryCard extends StatefulWidget {
  const TransactionsHistorySummaryCard({
    super.key,
    required this.totalCount,
    required this.totalIncome,
    required this.totalExpense,
    required this.netBalance,
  });

  final int totalCount;
  final double totalIncome;
  final double totalExpense;
  final double netBalance;

  @override
  State<TransactionsHistorySummaryCard> createState() =>
      _TransactionsHistorySummaryCardState();
}

class _TransactionsHistorySummaryCardState
    extends State<TransactionsHistorySummaryCard> {
  late final Stream<BoxEvent> _userStream;

  @override
  void initState() {
    super.initState();
    _userStream = HiveService.watchUserModel();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<BoxEvent>(
      stream: _userStream,
      builder: (context, _) {
        final rawCurrency = HiveService.getUserModel()?.defaultCurrency ?? 'EGP';
        final l10n = context.l10n;
        final palette = context.palette;

        return Container(
          margin: const EdgeInsets.symmetric(vertical: 14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: palette.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: palette.subtleBorder),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomText(
                    l10n.historyTransactionsFound(widget.totalCount),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: palette.textSecondary,
                    ),
                  ),
                  Row(
                    children: [
                      CustomText(
                        l10n.historyNet,
                        style: TextStyle(
                          fontSize: 12,
                          color: palette.textMuted,
                        ),
                      ),
                      CustomText(
                        context.formatCurrency(
                          rawCurrency,
                          widget.netBalance.abs().toStringAsFixed(2),
                          sign: widget.netBalance >= 0 ? '+' : '-',
                        ),
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: widget.netBalance >= 0
                              ? Colors.green
                              : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Divider(color: palette.divider, height: 1),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: StatMetricItem(
                      label: l10n.historyIncome,
                      value: context.formatCurrency(
                        rawCurrency,
                        widget.totalIncome.toStringAsFixed(2),
                        sign: '+',
                      ),
                      color: Colors.green,
                      icon: Icons.arrow_downward_rounded,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ),
                  Container(width: 1, height: 36, color: palette.divider),
                  Expanded(
                    child: StatMetricItem(
                      label: l10n.historyExpenses,
                      value: context.formatCurrency(
                        rawCurrency,
                        widget.totalExpense.toStringAsFixed(2),
                        sign: '-',
                      ),
                      color: Colors.red,
                      icon: Icons.arrow_upward_rounded,
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
