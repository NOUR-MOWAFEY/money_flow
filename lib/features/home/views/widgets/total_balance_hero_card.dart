import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/home/views/widgets/total_balance_allocation_bar.dart';
import 'package:money_flow/features/home/views/widgets/total_balance_breakdown_item.dart';
import 'package:money_flow/features/home/views/widgets/total_balance_hero_header.dart';

class TotalBalanceHeroCard extends StatelessWidget {
  const TotalBalanceHeroCard({
    super.key,
    required this.totalBalance,
    required this.mainBalance,
    required this.environmentsBalance,
    required this.currency,
    required this.activeEnvironmentsCount,
    required this.isHidden,
  });

  final double totalBalance;
  final double mainBalance;
  final double environmentsBalance;
  final String currency;
  final int activeEnvironmentsCount;
  final bool isHidden;

  static const Color _environmentsColor = Color(0xFF10B981);

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final displayText = isHidden
        ? context.formatCurrency(currency, '••••••')
        : context.formatCurrency(
            currency,
            totalBalance.abs().toStringAsFixed(2),
            sign: totalBalance < 0 ? '-' : '',
          );

    final positiveMain = mainBalance > 0 ? mainBalance : 0.0;
    final positiveEnv = environmentsBalance > 0 ? environmentsBalance : 0.0;
    final combinedPositive = positiveMain + positiveEnv;

    final double mainRatio = combinedPositive > 0 ? (positiveMain / combinedPositive) : 0.5;
    final double envRatio = combinedPositive > 0 ? (positiveEnv / combinedPositive) : 0.5;

    final String mainPctText = combinedPositive > 0
        ? '${(mainRatio * 100).toStringAsFixed(0)}%'
        : '--';
    final String envPctText = combinedPositive > 0
        ? '${(envRatio * 100).toStringAsFixed(0)}%'
        : '--';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            palette.surface,
            palette.surface.withValues(alpha: 0.9),
          ],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: palette.subtleBorder,
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: palette.isDark ? 0.25 : 0.06),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TotalBalanceHeroHeader(
            activeEnvironmentsCount: activeEnvironmentsCount,
          ),
          const SizedBox(height: 20),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: CustomText(
              displayText,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: palette.text,
                letterSpacing: 0.5,
              ),
            ),
          ),
          const SizedBox(height: 18),
          TotalBalanceAllocationBar(
            mainRatio: mainRatio,
            envRatio: envRatio,
            hasPositiveFunds: combinedPositive > 0,
            environmentsColor: _environmentsColor,
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: TotalBalanceBreakdownItem(
                  dotColor: palette.primary,
                  title: context.l10n.totalBalanceMainLedger,
                  percentage: mainPctText,
                  amount: isHidden
                      ? '••••••'
                      : context.formatCurrency(
                          currency,
                          mainBalance.abs().toStringAsFixed(2),
                          sign: mainBalance < 0 ? '-' : '',
                        ),
                ),
              ),
              Container(
                height: 36,
                width: 1,
                color: palette.divider,
                margin: const EdgeInsets.symmetric(horizontal: 12),
              ),
              Expanded(
                child: TotalBalanceBreakdownItem(
                  dotColor: _environmentsColor,
                  title: context.l10n.homeEnvironments,
                  percentage: envPctText,
                  amount: isHidden
                      ? '••••••'
                      : context.formatCurrency(
                          currency,
                          environmentsBalance.toStringAsFixed(2),
                        ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
