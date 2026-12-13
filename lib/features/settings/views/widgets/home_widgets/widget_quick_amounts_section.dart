import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_toggle_switch.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/view_model/home_widget_settings_cubit/home_widget_settings_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/home_widgets/edit_quick_amount_dialog.dart';
import 'package:money_flow/features/settings/views/widgets/home_widgets/quick_amount_chip_tile.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';

class WidgetQuickAmountsSection extends StatelessWidget {
  const WidgetQuickAmountsSection({
    super.key,
    required this.settings,
    required this.currency,
  });

  final HomeWidgetSettings settings;
  final String currency;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    final amounts = settings.normalizedAmounts;
    final primary = palette.primary;
    final isAdditive = settings.amountMode == HomeWidgetAmountMode.additive;

    return SettingsSection(
      title: l10n.widgetQuickAmountChips,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: CustomText(
                  l10n.widgetCustomizeAmountHint,
                  color: palette.textMuted,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              GestureDetector(
                onTap: () {
                  context.read<HomeWidgetSettingsCubit>().resetQuickAmounts();
                },
                child: CustomText(
                  l10n.commonReset,
                  color: primary,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(HomeWidgetSettings.quickAmountsCount, (
              index,
            ) {
              final formatted = HomeWidgetSettings.formatChipAmount(
                amounts[index],
              );
              final label = isAdditive ? '+$formatted' : formatted;
              return Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.only(end: index < 3 ? 8 : 0),
                  child: QuickAmountChipTile(
                    label: label,
                    currency: currency,
                    primaryColor: primary,
                    onTap: () => _showEditAmountDialog(
                      context,
                      index: index,
                      currentAmount: amounts[index],
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 18),
          CustomText(
            l10n.widgetAmountTapBehavior,
            style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 10),
          CustomToggleSwitch<HomeWidgetAmountMode>(
            current: settings.amountMode,
            values: HomeWidgetAmountMode.values,
            itemLabelBuilder: (mode) => mode.localizedLabel(l10n),
            backgroundColor: palette.surfaceElevated,
            onChanged: (mode) {
              context.read<HomeWidgetSettingsCubit>().setAmountMode(mode);
            },
          ),
          const SizedBox(height: 10),
          CustomText(
            isAdditive ? l10n.widgetAdditiveDesc : l10n.widgetExactDesc,
            color: palette.textMuted,
            style: const TextStyle(fontSize: 12, height: 1.4),
          ),
        ],
      ),
    );
  }

  Future<void> _showEditAmountDialog(
    BuildContext context, {
    required int index,
    required double currentAmount,
  }) async {
    final cubit = context.read<HomeWidgetSettingsCubit>();
    final result = await showDialog<double>(
      context: context,
      builder: (_) => EditQuickAmountDialog(
        index: index,
        currentAmount: currentAmount,
        currency: currency,
      ),
    );

    if (result != null) {
      await cubit.updateQuickAmount(index, result);
    }
  }
}
