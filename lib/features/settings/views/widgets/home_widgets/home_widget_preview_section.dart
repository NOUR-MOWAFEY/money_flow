import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/home_widget_service.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/view_model/home_widget_settings_cubit/home_widget_settings_state.dart';
import 'package:money_flow/features/settings/views/widgets/home_widgets/pin_widget_button.dart';
import 'package:money_flow/features/settings/views/widgets/home_widgets/quick_add_widget_preview.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';

class HomeWidgetPreviewSection extends StatelessWidget {
  const HomeWidgetPreviewSection({super.key, required this.state});

  final HomeWidgetSettingsState state;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;
    final amounts = state.settings.normalizedAmounts;
    final isAdditive = state.settings.amountMode == HomeWidgetAmountMode.additive;

    final l10n = context.l10n;
    return SettingsSection(
      title: l10n.widgetLivePreviewTitle,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          QuickAddWidgetPreview(
            categories: state.quickCategories,
            amounts: amounts,
            currency: state.currency,
            isAdditive: isAdditive,
            primaryColor: primary,
          ),
          const SizedBox(height: 12),
          PinWidgetButton(
            label: l10n.widgetAddToHomeScreen,
            primaryColor: primary,
            onTap: () => _pinWidget(context),
          ),
        ],
      ),
    );
  }

  Future<void> _pinWidget(BuildContext context) async {
    final launched = await HomeWidgetService.instance.requestPinWidget();
    if (!context.mounted) return;
    final l10n = context.l10n;
    if (launched) {
      ShowToastification.success(context, l10n.widgetPinConfirmToast);
    } else {
      ShowToastification.warning(context, l10n.widgetPinFallbackToast);
    }
  }
}
