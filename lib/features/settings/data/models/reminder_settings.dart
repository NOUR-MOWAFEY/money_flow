import 'package:intl/intl.dart';
import 'package:money_flow/l10n/app_localizations.dart';

enum ReminderMode {
  auto('Auto'),
  manual('Manual');

  const ReminderMode(this.label);

  final String label;

  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      ReminderMode.auto => l10n.reminderModeAuto,
      ReminderMode.manual => l10n.reminderModeManual,
    };
  }
}

enum ReminderPauseMode {
  off('Off'),
  cooldown('Cooldown'),
  restOfDay('All Day');

  const ReminderPauseMode(this.label);

  final String label;

  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      ReminderPauseMode.off => l10n.reminderPauseModeOff,
      ReminderPauseMode.cooldown => l10n.reminderPauseModeCooldown,
      ReminderPauseMode.restOfDay => l10n.reminderPauseModeAllDay,
    };
  }
}

class ReminderTime implements Comparable<ReminderTime> {
  const ReminderTime({required this.hour, required this.minute});

  final int hour;
  final int minute;

  int get totalMinutes => hour * 60 + minute;

  String get formatted12h {
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour % 12 == 0 ? 12 : hour % 12;
    final displayMinute = minute.toString().padLeft(2, '0');
    return '$displayHour:$displayMinute $period';
  }

  /// Formats the time using the locale's 12-hour convention.
  String localizedFormatted12h([String? localeName]) {
    final targetLocale = localeName ?? Intl.defaultLocale;
    try {
      final safeLocale = targetLocale != null && DateFormat.localeExists(targetLocale)
          ? targetLocale
          : null;
      return DateFormat.jm(safeLocale).format(
        DateTime(2000, 1, 1, hour, minute),
      );
    } catch (_) {
      return formatted12h;
    }
  }

  String toStorageString() {
    final h = hour.toString().padLeft(2, '0');
    final m = minute.toString().padLeft(2, '0');
    return '$h:$m';
  }

  static ReminderTime? tryParse(String raw) {
    final parts = raw.split(':');
    if (parts.length != 2) return null;
    final h = int.tryParse(parts[0]);
    final m = int.tryParse(parts[1]);
    if (h == null || m == null || h < 0 || h > 23 || m < 0 || m > 59) {
      return null;
    }
    return ReminderTime(hour: h, minute: m);
  }

  @override
  int compareTo(ReminderTime other) => totalMinutes.compareTo(other.totalMinutes);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ReminderTime && hour == other.hour && minute == other.minute;

  @override
  int get hashCode => Object.hash(hour, minute);
}

class ReminderSettings {
  const ReminderSettings({
    this.isEnabled = false,
    this.mode = ReminderMode.auto,
    this.autoCount = 3,
    this.manualTimes = const [ReminderTime(hour: 21, minute: 0)],
    this.pauseMode = ReminderPauseMode.off,
  });

  static const int minCount = 1;
  static const int maxCount = 5;

  static const Map<int, List<ReminderTime>> autoPresets = {
    1: [ReminderTime(hour: 21, minute: 0)],
    2: [ReminderTime(hour: 13, minute: 0), ReminderTime(hour: 21, minute: 0)],
    3: [
      ReminderTime(hour: 12, minute: 0),
      ReminderTime(hour: 17, minute: 0),
      ReminderTime(hour: 21, minute: 30),
    ],
    4: [
      ReminderTime(hour: 10, minute: 0),
      ReminderTime(hour: 14, minute: 0),
      ReminderTime(hour: 18, minute: 0),
      ReminderTime(hour: 21, minute: 30),
    ],
    5: [
      ReminderTime(hour: 10, minute: 0),
      ReminderTime(hour: 13, minute: 0),
      ReminderTime(hour: 16, minute: 0),
      ReminderTime(hour: 19, minute: 0),
      ReminderTime(hour: 22, minute: 0),
    ],
  };

  final bool isEnabled;
  final ReminderMode mode;
  final int autoCount;
  final List<ReminderTime> manualTimes;
  final ReminderPauseMode pauseMode;

  int get activeCount =>
      mode == ReminderMode.auto ? autoCount : manualTimes.length;

  List<ReminderTime> get activeTimes {
    if (mode == ReminderMode.auto) {
      final clamped = autoCount.clamp(minCount, maxCount);
      return autoPresets[clamped] ?? autoPresets[3]!;
    }
    return [...manualTimes]..sort();
  }

  String get summaryText {
    if (!isEnabled) return 'Off';
    final count = activeCount;
    final unit = count == 1 ? 'reminder' : 'reminders';
    return '${mode.label} · $count $unit daily';
  }

  /// Returns a localized summary describing reminder status, mode, and count.
  String localizedSummaryText(AppLocalizations l10n) {
    if (!isEnabled) return l10n.reminderSummaryOff;
    return l10n.reminderSummaryActive(mode.localizedLabel(l10n), activeCount);
  }

  ReminderSettings copyWith({
    bool? isEnabled,
    ReminderMode? mode,
    int? autoCount,
    List<ReminderTime>? manualTimes,
    ReminderPauseMode? pauseMode,
  }) {
    return ReminderSettings(
      isEnabled: isEnabled ?? this.isEnabled,
      mode: mode ?? this.mode,
      autoCount: autoCount ?? this.autoCount,
      manualTimes: manualTimes ?? this.manualTimes,
      pauseMode: pauseMode ?? this.pauseMode,
    );
  }
}
