import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/data/services/reminder_schedule_helper.dart';
import 'package:money_flow/features/settings/view_model/notification_settings_cubit/notification_settings_cubit.dart';

void main() {
  late Directory tempDir;

  setUpAll(() {
    HiveService.registerAdapters();
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('notification_settings_');
    Hive.init(tempDir.path);
    await HiveService.openBoxes();
  });

  tearDown(() async {
    await Hive.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('ReminderScheduleHelper', () {
    test('nextTriggerDate uses today when pauseMode is off and slot is later today', () {
      final now = DateTime(2026, 5, 10, 14, 0);
      const time = ReminderTime(hour: 21, minute: 0);

      final next = ReminderScheduleHelper.nextTriggerDate(
        now: now,
        time: time,
        pauseMode: ReminderPauseMode.off,
        lastLoggedAt: now,
      );
      expect(next, DateTime(2026, 5, 10, 21, 0));
    });

    test('nextTriggerDate applies 3h cooldown only to slots within cooldown window', () {
      final now = DateTime(2026, 5, 10, 11, 30);

      // Slot at 13:00 is within 3h of 11:30 -> skipped to tomorrow
      expect(
        ReminderScheduleHelper.nextTriggerDate(
          now: now,
          time: const ReminderTime(hour: 13, minute: 0),
          pauseMode: ReminderPauseMode.cooldown,
          lastLoggedAt: now,
        ),
        DateTime(2026, 5, 11, 13, 0),
      );

      // Slot at 16:00 is after 14:30 -> fires today
      expect(
        ReminderScheduleHelper.nextTriggerDate(
          now: now,
          time: const ReminderTime(hour: 16, minute: 0),
          pauseMode: ReminderPauseMode.cooldown,
          lastLoggedAt: now,
        ),
        DateTime(2026, 5, 10, 16, 0),
      );
    });

    test('nextTriggerDate moves to tomorrow when pauseMode is restOfDay and logged today', () {
      final now = DateTime(2026, 5, 10, 8, 30);

      expect(
        ReminderScheduleHelper.nextTriggerDate(
          now: now,
          time: const ReminderTime(hour: 21, minute: 0),
          pauseMode: ReminderPauseMode.restOfDay,
          lastLoggedAt: now,
        ),
        DateTime(2026, 5, 11, 21, 0),
      );

      // Logged yesterday does not skip today
      expect(
        ReminderScheduleHelper.nextTriggerDate(
          now: now,
          time: const ReminderTime(hour: 21, minute: 0),
          pauseMode: ReminderPauseMode.restOfDay,
          lastLoggedAt: DateTime(2026, 5, 9, 20, 0),
        ),
        DateTime(2026, 5, 10, 21, 0),
      );
    });

    test('resizeManualTimes preserves existing slots and avoids duplicates', () {
      final resized = ReminderScheduleHelper.resizeManualTimes(
        const [ReminderTime(hour: 8, minute: 30)],
        3,
      );
      expect(resized.length, 3);
      expect(resized.contains(const ReminderTime(hour: 8, minute: 30)), isTrue);
      expect(resized.toSet().length, 3);
    });

    test('updateManualTimeAt rejects duplicate times and sorts chronologically', () {
      final initial = const [
        ReminderTime(hour: 9, minute: 0),
        ReminderTime(hour: 21, minute: 0),
      ];

      expect(
        ReminderScheduleHelper.updateManualTimeAt(
          initial,
          0,
          const ReminderTime(hour: 21, minute: 0),
        ),
        isNull,
      );

      final updated = ReminderScheduleHelper.updateManualTimeAt(
        initial,
        1,
        const ReminderTime(hour: 7, minute: 15),
      );
      expect(updated, const [
        ReminderTime(hour: 7, minute: 15),
        ReminderTime(hour: 9, minute: 0),
      ]);
    });
  });

  group('NotificationSettingsCubit', () {
    test('defaults pauseMode to off and persists pauseMode updates', () async {
      final synced = <ReminderSettings>[];
      final cubit = NotificationSettingsCubit(
        requestPermissions: () async => true,
        syncSchedule: (settings) async => synced.add(settings),
      );

      expect(cubit.state.settings.isEnabled, isFalse);
      expect(cubit.state.settings.pauseMode, ReminderPauseMode.off);

      await cubit.setEnabled(true);
      await cubit.setPauseMode(ReminderPauseMode.cooldown);
      expect(cubit.state.settings.pauseMode, ReminderPauseMode.cooldown);
      expect(synced.last.pauseMode, ReminderPauseMode.cooldown);

      await cubit.setCount(5);
      expect(cubit.state.settings.activeTimes.length, 5);

      await cubit.setMode(ReminderMode.manual);
      await cubit.setCount(2);
      expect(cubit.state.settings.mode, ReminderMode.manual);
      expect(cubit.state.settings.manualTimes.length, 2);

      final persisted =
          HiveService.instance.userStorage.getReminderSettings();
      expect(persisted.isEnabled, isTrue);
      expect(persisted.pauseMode, ReminderPauseMode.cooldown);
      expect(persisted.mode, ReminderMode.manual);
      expect(persisted.manualTimes.length, 2);

      await cubit.close();
    });

    test('keeps reminders disabled and emits message when permission denied', () async {
      final cubit = NotificationSettingsCubit(
        requestPermissions: () async => false,
        syncSchedule: (_) async {},
      );

      await cubit.setEnabled(true);
      expect(cubit.state.settings.isEnabled, isFalse);
      expect(cubit.state.infoMessage, isNotNull);

      await cubit.close();
    });
  });
}
