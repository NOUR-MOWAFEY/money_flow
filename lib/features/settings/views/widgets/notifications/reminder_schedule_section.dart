import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/data/services/reminder_schedule_helper.dart';
import 'package:money_flow/features/settings/view_model/notification_settings_cubit/notification_settings_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/notifications/reminder_count_selector.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';

class ReminderScheduleSection extends StatelessWidget {
  const ReminderScheduleSection({super.key, required this.settings});

  final ReminderSettings settings;

  Future<void> _pickTime(
    BuildContext context,
    int index,
    ReminderTime current,
  ) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: current.hour, minute: current.minute),
    );
    if (picked == null || !context.mounted) return;

    await context.read<NotificationSettingsCubit>().updateManualTime(
      index,
      ReminderTime(hour: picked.hour, minute: picked.minute),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final times = settings.activeTimes;
    final isManual = settings.mode == ReminderMode.manual;

    return SettingsSection(
      title: isManual
          ? l10n.reminderCustomSchedule
          : l10n.reminderAutoSchedule,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            l10n.reminderPerDay,
            color: context.palette.textMuted,
            style: TextStyle(fontSize: 13, color: context.palette.textMuted),
          ),
          const SizedBox(height: 10),
          ReminderCountSelector(
            selectedCount: settings.activeCount,
            onCountSelected: (count) =>
                context.read<NotificationSettingsCubit>().setCount(count),
          ),
          const SizedBox(height: 16),
          ...List.generate(times.length, (index) {
            final time = times[index];
            final message = ReminderScheduleHelper.messageForSlot(
              slotIndex: index,
              time: time,
              l10n: l10n,
            );

            return Padding(
              padding: EdgeInsets.only(
                bottom: index == times.length - 1 ? 0 : 10,
              ),
              child: _ReminderSlotTile(
                index: index,
                time: time,
                messageTitle: message.title,
                isEditable: isManual,
                onTap: isManual ? () => _pickTime(context, index, time) : null,
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _ReminderSlotTile extends StatelessWidget {
  const _ReminderSlotTile({
    required this.index,
    required this.time,
    required this.messageTitle,
    required this.isEditable,
    this.onTap,
  });

  final int index;
  final ReminderTime time;
  final String messageTitle;
  final bool isEditable;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).primaryColor;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: context.palette.surfaceElevated,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: primary.withValues(alpha: 0.18),
                child: CustomText(
                  '${index + 1}',
                  color: primary,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      time.localizedFormatted12h(context.l10n.localeName),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 2),
                    CustomText(
                      messageTitle,
                      color: context.palette.textMuted,
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: 12,
                        color: context.palette.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              if (isEditable)
                Icon(
                  Icons.access_time_rounded,
                  size: 18,
                  color: context.palette.textMuted,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
