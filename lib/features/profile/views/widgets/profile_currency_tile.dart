import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_currencies.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/profile/view_model/profile_cubit/profile_cubit.dart';
import 'package:money_flow/features/settings/views/currency_view.dart';

class ProfileCurrencyTile extends StatelessWidget {
  const ProfileCurrencyTile({super.key, required this.currencyCode});

  final String currencyCode;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final currency = AppCurrencies.findByCode(currencyCode);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          context.l10n.settingsDefaultCurrency,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: palette.textSecondary,
          ),
        ),
        const SizedBox(height: 8),
        InkWell(
          onTap: () async {
            final selectedCode = await Navigator.of(context).push<String>(
              MaterialPageRoute(builder: (_) => const CurrencyView()),
            );
            if (selectedCode != null && context.mounted) {
              context.read<ProfileCubit>().updateCurrency(selectedCode);
            }
          },
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: palette.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: palette.subtleBorder),
            ),
            child: Row(
              children: [
                CustomText(
                  currency.flag,
                  style: const TextStyle(fontSize: 22),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        currency.localizedSymbol(context.l10n),
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      CustomText(
                        currency.localizedName(context.l10n),
                        style: TextStyle(
                          fontSize: 12,
                          color: palette.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                CustomText(
                  currency.localizedSymbol(context.l10n),
                  color: palette.primary,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 8),
                Icon(
                  Icons.chevron_right_rounded,
                  color: palette.textSubtle,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
