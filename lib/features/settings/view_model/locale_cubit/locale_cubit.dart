import 'dart:async';
import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/home_widget_service.dart';
import 'package:money_flow/core/services/notification_service.dart';
import 'package:money_flow/features/settings/data/models/app_language.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';

/// Manages the active application language preference, persisted via Hive.
class LocaleCubit extends Cubit<AppLanguage> {
  LocaleCubit({
    UserStorageService? userStorage,
    Future<void> Function(ReminderSettings settings)? syncNotifications,
    Future<void> Function()? syncWidgets,
  }) : userStorage = userStorage ?? HiveService.instance.userStorage,
       _syncNotifications =
           syncNotifications ?? NotificationService.instance.syncSchedule,
       _syncWidgets = syncWidgets ?? HomeWidgetService.instance.syncWidgets,
       super((userStorage ?? HiveService.instance.userStorage).appLanguage) {
    _syncIntlLocale(state);
    _subscription = this.userStorage.watchAppLanguage().listen((_) {
      if (!isClosed) {
        final next = this.userStorage.appLanguage;
        _syncIntlLocale(next);
        emit(next);
      }
    });
  }

  final UserStorageService userStorage;
  final Future<void> Function(ReminderSettings settings) _syncNotifications;
  final Future<void> Function() _syncWidgets;
  StreamSubscription? _subscription;

  void _syncIntlLocale(AppLanguage language) {
    final code = language.locale?.languageCode ??
        PlatformDispatcher.instance.locale.languageCode;
    final effective = code == 'ar' ? 'ar' : 'en';
    Intl.defaultLocale = effective;
    unawaited(initializeDateFormatting(effective));
  }

  /// Updates and persists the active application language.
  Future<void> setLanguage(AppLanguage language) async {
    if (state == language) return;
    _syncIntlLocale(language);
    emit(language);
    await userStorage.setAppLanguage(language);
    await _resyncExternalSurfaces();
  }

  /// Resets language preference back to system default.
  Future<void> resetToSystem() async {
    _syncIntlLocale(AppLanguage.system);
    emit(AppLanguage.system);
    await userStorage.resetAppLanguage();
    await _resyncExternalSurfaces();
  }

  /// Re-schedules active reminder notifications and pushes a fresh widget
  /// snapshot so OS-rendered surfaces reflect the newly selected language immediately.
  Future<void> _resyncExternalSurfaces() async {
    try {
      await _syncWidgets();
    } catch (_) {
      // Ignore if platform channel is unavailable (e.g. unit tests).
    }
    try {
      final reminderSettings = userStorage.getReminderSettings();
      if (!reminderSettings.isEnabled) return;
      await _syncNotifications(reminderSettings);
    } catch (_) {
      // Ignore if notification plugin or storage is unavailable (e.g. unit tests).
    }
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
