import 'package:money_flow/features/settings/data/models/reminder_settings.dart';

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

  static const List<ReminderMessage> _morningMessages = [
    (
      title: 'Good morning! Any early spending?',
      body: 'Log your coffee, breakfast, or commute in seconds.',
    ),
    (
      title: 'Start your day on track',
      body: 'Add any morning expenses before the day gets busy.',
    ),
  ];

  static const List<ReminderMessage> _afternoonMessages = [
    (
      title: 'Midday check-in',
      body: 'Take 10 seconds to record your lunch or morning expenses.',
    ),
    (
      title: 'Keep your balance accurate',
      body: 'Any afternoon purchases or bills? Add them to Money Flow.',
    ),
  ];

  static const List<ReminderMessage> _eveningMessages = [
    (
      title: 'Evening expense check',
      body: "Log today's spending while it's still fresh in mind.",
    ),
    (
      title: 'Almost done for the day',
      body: 'Did you have any evening expenses or income today?',
    ),
  ];

  static const List<ReminderMessage> _nightMessages = [
    (
      title: 'Quick daily wrap-up',
      body: "Did you log all of today's transactions in Money Flow?",
    ),
    (
      title: 'Before you call it a night',
      body: 'Record any last transactions to keep your reports accurate.',
    ),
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
  }) {
    final List<ReminderMessage> pool;
    if (time.hour >= 5 && time.hour < 12) {
      pool = _morningMessages;
    } else if (time.hour >= 12 && time.hour < 17) {
      pool = _afternoonMessages;
    } else if (time.hour >= 17 && time.hour < 21) {
      pool = _eveningMessages;
    } else {
      pool = _nightMessages;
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
