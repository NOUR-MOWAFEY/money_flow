import 'package:flutter/material.dart';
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

    return SettingsSection(
      title: 'Live Widget Preview',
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
            label: 'Add Quick Add Widget to Home Screen',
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
    if (launched) {
      ShowToastification.success(
        context,
        'Confirm on your launcher to place the Quick Add widget.',
      );
    } else {
      ShowToastification.warning(
        context,
        'Long-press your home screen and pick Money Flow Quick Add from Widgets.',
      );
    }
  }
}
