import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/data/services/reminder_schedule_helper.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  NotificationService._();

  static final NotificationService instance = NotificationService._();

  static const String _channelId = 'daily_transaction_reminders';
  static const String _channelName = 'Daily Transaction Reminders';
  static const String _channelDescription =
      'Reminders to log your daily income and expenses';
  static const String addTransactionPayload = 'add_transaction';
  static const int _baseNotificationId = 100;

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  final StreamController<void> _openAddTransactionController =
      StreamController<void>.broadcast();

  bool _isInitialized = false;
  bool _pendingAddTransaction = false;

  Stream<void> get onOpenAddTransaction => _openAddTransactionController.stream;

  Future<void> init() async {
    if (_isInitialized) return;

    await _configureLocalTimezone();

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/launcher_icon',
    );
    const darwinSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: darwinSettings,
    );

    await _plugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationResponse,
    );

    final launchDetails = await _plugin.getNotificationAppLaunchDetails();
    if (launchDetails?.didNotificationLaunchApp == true &&
        launchDetails?.notificationResponse?.payload == addTransactionPayload) {
      _pendingAddTransaction = true;
    }

    _isInitialized = true;
  }

  Future<void> _configureLocalTimezone() async {
    tz_data.initializeTimeZones();
    try {
      final tzInfo = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(tzInfo.identifier));
    } catch (_) {
      // Keep default timezone fallback if OS timezone lookup fails.
    }
  }

  void _onNotificationResponse(NotificationResponse response) {
    if (response.payload != addTransactionPayload) return;
    _pendingAddTransaction = true;
    _openAddTransactionController.add(null);
  }

  bool consumePendingAddTransaction() {
    if (!_pendingAddTransaction) return false;
    _pendingAddTransaction = false;
    return true;
  }

  Future<bool> requestPermissions() async {
    await init();

    if (defaultTargetPlatform == TargetPlatform.iOS) {
      final iosPlugin = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      final granted = await iosPlugin?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
      );
      return granted ?? false;
    }

    if (defaultTargetPlatform == TargetPlatform.android) {
      final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      final granted =
          await androidPlugin?.requestNotificationsPermission() ?? true;
      await androidPlugin?.requestExactAlarmsPermission();
      return granted;
    }

    return true;
  }

  Future<void> syncSchedule(
    ReminderSettings settings, {
    DateTime? lastLoggedAt,
  }) async {
    if (!_isInitialized) return;

    await cancelAllReminders();
    if (!settings.isEnabled) return;

    final scheduleMode = await _resolveAndroidScheduleMode();
    final now = DateTime.now();
    final effectiveLastLogged =
        lastLoggedAt ?? HiveService.instance.userStorage.getLastTransactionLoggedAt();
    final times = settings.activeTimes;

    for (int i = 0; i < times.length; i++) {
      final time = times[i];
      final nextDate = ReminderScheduleHelper.nextTriggerDate(
        now: now,
        time: time,
        pauseMode: settings.pauseMode,
        lastLoggedAt: effectiveLastLogged,
      );
      final scheduledTzDate = tz.TZDateTime(
        tz.local,
        nextDate.year,
        nextDate.month,
        nextDate.day,
        nextDate.hour,
        nextDate.minute,
      );
      final message = ReminderScheduleHelper.messageForSlot(
        slotIndex: i,
        time: time,
      );

      await _scheduleSingle(
        id: _baseNotificationId + i,
        title: message.title,
        body: message.body,
        scheduledDate: scheduledTzDate,
        scheduleMode: scheduleMode,
      );
    }
  }

  Future<void> cancelAllReminders() async {
    if (!_isInitialized) return;
    for (int i = 0; i < ReminderSettings.maxCount; i++) {
      await _plugin.cancel(_baseNotificationId + i);
    }
  }

  Future<AndroidScheduleMode> _resolveAndroidScheduleMode() async {
    if (defaultTargetPlatform != TargetPlatform.android) {
      return AndroidScheduleMode.inexactAllowWhileIdle;
    }
    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    final canExact =
        await androidPlugin?.canScheduleExactNotifications() ?? false;
    return canExact
        ? AndroidScheduleMode.exactAllowWhileIdle
        : AndroidScheduleMode.inexactAllowWhileIdle;
  }

  Future<void> _scheduleSingle({
    required int id,
    required String title,
    required String body,
    required tz.TZDateTime scheduledDate,
    required AndroidScheduleMode scheduleMode,
  }) async {
    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        _channelId,
        _channelName,
        channelDescription: _channelDescription,
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    );

    try {
      await _plugin.zonedSchedule(
        id,
        title,
        body,
        scheduledDate,
        details,
        androidScheduleMode: scheduleMode,
        matchDateTimeComponents: DateTimeComponents.time,
        payload: addTransactionPayload,
      );
    } on PlatformException {
      if (scheduleMode == AndroidScheduleMode.exactAllowWhileIdle) {
        await _plugin.zonedSchedule(
          id,
          title,
          body,
          scheduledDate,
          details,
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.time,
          payload: addTransactionPayload,
        );
      }
    }
  }
}
