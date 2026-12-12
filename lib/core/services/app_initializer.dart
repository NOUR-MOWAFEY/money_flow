import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/home_widget_service.dart';
import 'package:money_flow/core/services/notification_service.dart';
import 'package:money_flow/features/security/data/services/app_lock_settings_service.dart';
import 'package:money_flow/features/security/data/services/pin_service.dart';

/// Coordinates one-time application startup tasks in dependency order.
abstract final class AppInitializer {
  /// Initializes local storage, notification services, home widgets, and
  /// reminder schedules before the root widget renders.
  static Future<void> init() async {
    await Hive.initFlutter();
    HiveService.registerAdapters();

    // Initialize storage boxes and independent platform services concurrently
    // before running post-storage tasks that read from Hive.
    await Future.wait([
      AppLockSettingsService.init(),
      HiveService.openBoxes(),
      _runSafely('NotificationService.init', NotificationService.instance.init),
    ]);

    // Clear stale Keychain/app-lock data on first launch (fresh install,
    // iOS reinstall, or after Profile & Settings reset).
    await _runSafely('AppInitializer.clearAppLockIfFirstTime', () async {
      await clearAppLockIfFirstTime();
    });

    // Drain any widget-queued transactions before syncing reminder schedules
    // so last-logged timestamps reflect quick-add entries.
    await _runSafely('HomeWidgetService.init', HomeWidgetService.instance.init);
    await _syncReminders();
  }

  /// Clears stored PIN and app lock preferences when [isFirstTime] is true.
  static Future<void> clearAppLockIfFirstTime({
    bool? isFirstTime,
    PinService? pinService,
    AppLockSettingsService? settingsService,
  }) async {
    if (!(isFirstTime ?? HiveService.isFirstTime)) return;
    await Future.wait([
      (settingsService ?? AppLockSettingsService()).reset(),
      (pinService ?? PinService()).clearPin(),
    ]);
  }

  static Future<void> _syncReminders() async {
    final reminderSettings = HiveService.instance.userStorage
        .getReminderSettings();
    if (!reminderSettings.isEnabled) return;

    await _runSafely(
      'NotificationService.syncSchedule',
      () => NotificationService.instance.syncSchedule(reminderSettings),
    );
  }

  static Future<void> _runSafely(
    String label,
    Future<void> Function() task,
  ) async {
    try {
      await task();
    } catch (error, stackTrace) {
      debugPrint('$label failed during startup: $error\n$stackTrace');
    }
  }
}
