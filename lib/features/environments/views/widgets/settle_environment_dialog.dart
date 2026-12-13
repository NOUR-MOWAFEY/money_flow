import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_button.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/environments/views/widgets/settle_environment_dialog_header.dart';
import 'package:money_flow/features/environments/views/widgets/settle_environment_remainder_checkbox.dart';

class SettleEnvironmentDialog extends StatefulWidget {
  const SettleEnvironmentDialog({
    super.key,
    required this.environment,
    required this.onConfirm,
  });

  final EnvironmentModel environment;
  final void Function(bool returnRemainder) onConfirm;

  @override
  State<SettleEnvironmentDialog> createState() =>
      _SettleEnvironmentDialogState();
}

class _SettleEnvironmentDialogState extends State<SettleEnvironmentDialog> {
  bool _returnRemainder = true;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;
    String currency = 'EGP';
    try {
      currency = HiveService.getUserModel()?.defaultCurrency ?? 'EGP';
    } catch (_) {}
    currency = context.localizedCurrency(currency);
    final remaining = widget.environment.currentBalance;
    final hasRemainder = remaining > 0;

    return AlertDialog(
      backgroundColor: palette.bg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const SettleEnvironmentDialogHeader(),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomText(
            l10n.envSettleConfirmDesc(widget.environment.name),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: palette.textSecondary,
              height: 1.4,
            ),
          ),
          if (hasRemainder) ...[
            const SizedBox(height: 16),
            SettleEnvironmentRemainderCheckbox(
              value: _returnRemainder,
              currency: currency,
              remaining: remaining,
              onChanged: (val) => setState(() => _returnRemainder = val),
            ),
          ],
        ],
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        CustomButton(
          title: l10n.commonCancel,
          width: 100,
          height: 42,
          color: palette.surface,
          textSize: 14,
          onTap: () => Navigator.of(context).pop(),
        ),
        CustomButton(
          title: l10n.envSettleButton,
          width: 120,
          height: 42,
          color: Colors.green,
          textSize: 14,
          onTap: () {
            Navigator.of(context).pop();
            widget.onConfirm(_returnRemainder);
          },
        ),
      ],
    );
  }
}
