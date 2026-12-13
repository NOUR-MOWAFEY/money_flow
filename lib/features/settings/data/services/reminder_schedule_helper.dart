import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/l10n/app_localizations.dart';

typedef ReminderMessage = ({String title, String body});

class ReminderScheduleHelper {
  const ReminderScheduleHelper._();

  static const Duration cooldownDuration = Duration(hours: 3);

  static const List<ReminderTime> _fallbackCandidateTimes = [
    ReminderTime(hour: 21, minute: 0),
    ReminderTime(hour: 13, minute: 0),
    ReminderTime(hour: 17, minute: 0),
    ReminderTime(hour: 10, minute: 0),
    ReminderTime(hour: 19, minute: 0),
  ];

  static List<ReminderMessage> _morningMessages(AppLocalizations l10n) => [
    (title: l10n.reminderMorning1Title, body: l10n.reminderMorning1Body),
    (title: l10n.reminderMorning2Title, body: l10n.reminderMorning2Body),
  ];

  static List<ReminderMessage> _afternoonMessages(AppLocalizations l10n) => [
    (title: l10n.reminderAfternoon1Title, body: l10n.reminderAfternoon1Body),
    (title: l10n.reminderAfternoon2Title, body: l10n.reminderAfternoon2Body),
  ];

  static List<ReminderMessage> _eveningMessages(AppLocalizations l10n) => [
    (title: l10n.reminderEvening1Title, body: l10n.reminderEvening1Body),
    (title: l10n.reminderEvening2Title, body: l10n.reminderEvening2Body),
  ];

  static List<ReminderMessage> _nightMessages(AppLocalizations l10n) => [
    (title: l10n.reminderNight1Title, body: l10n.reminderNight1Body),
    (title: l10n.reminderNight2Title, body: l10n.reminderNight2Body),
  ];

  static List<ReminderTime> resizeManualTimes(
    List<ReminderTime> current,
    int targetCount,
  ) {
    final clamped = targetCount.clamp(
      ReminderSettings.minCount,
      ReminderSettings.maxCount,
    );
    final updated = [...current];

    if (updated.length > clamped) {
      return (updated.sublist(0, clamped))..sort();
    }

    for (final candidate in _fallbackCandidateTimes) {
      if (updated.length >= clamped) break;
      if (!updated.contains(candidate)) {
        updated.add(candidate);
      }
    }

    int fallbackMinute = 9 * 60;
    while (updated.length < clamped) {
      final candidate = ReminderTime(
        hour: (fallbackMinute ~/ 60) % 24,
        minute: fallbackMinute % 60,
      );
      if (!updated.contains(candidate)) {
        updated.add(candidate);
      }
      fallbackMinute += 60;
    }

    return updated..sort();
  }

  static List<ReminderTime>? updateManualTimeAt(
    List<ReminderTime> current,
    int index,
    ReminderTime newTime,
  ) {
    if (index < 0 || index >= current.length) return null;

    for (int i = 0; i < current.length; i++) {
      if (i != index && current[i] == newTime) {
        return null;
      }
    }

    final updated = [...current];
    updated[index] = newTime;
    updated.sort();
    return updated;
  }

  static ReminderMessage messageForSlot({
    required int slotIndex,
    required ReminderTime time,
    AppLocalizations? l10n,
  }) {
    final strings = l10n ?? currentAppLocalizations();
    final List<ReminderMessage> pool;
    if (time.hour >= 5 && time.hour < 12) {
      pool = _morningMessages(strings);
    } else if (time.hour >= 12 && time.hour < 17) {
      pool = _afternoonMessages(strings);
    } else if (time.hour >= 17 && time.hour < 21) {
      pool = _eveningMessages(strings);
    } else {
      pool = _nightMessages(strings);
    }

    return pool[slotIndex % pool.length];
  }

  static bool isSameCalendarDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Computes the next local [DateTime] when [time] should fire relative to [now].
  /// Applies [pauseMode] against [lastLoggedAt] so cooldown skips only slots
  /// within [cooldownDuration] and rest-of-day skips remaining slots today.
  static DateTime nextTriggerDate({
    required DateTime now,
    required ReminderTime time,
    ReminderPauseMode pauseMode = ReminderPauseMode.off,
    DateTime? lastLoggedAt,
  }) {
    final todaySlot = DateTime(
      now.year,
      now.month,
      now.day,
      time.hour,
      time.minute,
    );

    if (!todaySlot.isAfter(now)) {
      return todaySlot.add(const Duration(days: 1));
    }

    if (lastLoggedAt != null) {
      if (pauseMode == ReminderPauseMode.restOfDay &&
          isSameCalendarDay(lastLoggedAt, now)) {
        return todaySlot.add(const Duration(days: 1));
      }

      if (pauseMode == ReminderPauseMode.cooldown &&
          !todaySlot.isAfter(lastLoggedAt.add(cooldownDuration))) {
        return todaySlot.add(const Duration(days: 1));
      }
    }

    return todaySlot;
  }
}
