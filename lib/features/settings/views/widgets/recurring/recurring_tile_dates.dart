import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/utils/date_formatter.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class RecurringTileDates extends StatelessWidget {
  const RecurringTileDates({
    super.key,
    required this.startDate,
    this.endDate,
  });

  final DateTime startDate;
  final DateTime? endDate;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _DateLabel(
          icon: Icons.event_outlined,
          prefix: l10n.recurringFromPrefix,
          text: DateFormatter.ddmy(startDate),
        ),
        const SizedBox(height: 6),
        _DateLabel(
          icon: Icons.event_busy_outlined,
          prefix: l10n.recurringUntilPrefix,
          text: endDate != null
              ? DateFormatter.ddmy(endDate!)
              : l10n.recurringNoEndDate,
        ),
      ],
    );
  }
}

class _DateLabel extends StatelessWidget {
  const _DateLabel({
    required this.icon,
    required this.text,
    required this.prefix,
  });

  final IconData icon;
  final String text;
  final String prefix;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 12, color: AppColors.grey),
        const SizedBox(width: 3),
        CustomText(
          '$prefix $text',
          color: AppColors.grey,
          style: const TextStyle(fontSize: 12, color: AppColors.grey),
        ),
      ],
    );
  }
}
