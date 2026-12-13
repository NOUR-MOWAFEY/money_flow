import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/notification_service.dart';
import 'package:money_flow/core/services/storage/user_storage_service.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/data/services/reminder_schedule_helper.dart';
import 'package:money_flow/features/settings/view_model/notification_settings_cubit/notification_settings_state.dart';

class NotificationSettingsCubit extends Cubit<NotificationSettingsState> {
  NotificationSettingsCubit({
    UserStorageService? userStorage,
    Future<bool> Function()? requestPermissions,
    Future<void> Function(ReminderSettings settings)? syncSchedule,
  })  : _userStorage = userStorage ?? const UserStorageService(),
        _requestPermissions =
            requestPermissions ?? NotificationService.instance.requestPermissions,
        _syncSchedule =
            syncSchedule ?? NotificationService.instance.syncSchedule,
        super(
          NotificationSettingsState(
            settings: (userStorage ?? const UserStorageService())
                .getReminderSettings(),
          ),
        );

  final UserStorageService _userStorage;
  final Future<bool> Function() _requestPermissions;
  final Future<void> Function(ReminderSettings settings) _syncSchedule;

  Future<void> setEnabled(bool enabled) async {
    if (enabled) {
      final granted = await _requestPermissions();
      if (!granted) {
        emit(
          state.copyWith(
            settings: state.settings.copyWith(isEnabled: false),
            infoMessage: currentAppLocalizations().reminderPermissionWarning,
          ),
        );
        return;
      }
    }

    await _applyAndSync(state.settings.copyWith(isEnabled: enabled));
  }

  Future<void> setMode(ReminderMode mode) async {
    if (state.settings.mode == mode) return;
    await _applyAndSync(state.settings.copyWith(mode: mode));
  }

  Future<void> setCount(int count) async {
    final clamped = count.clamp(
      ReminderSettings.minCount,
      ReminderSettings.maxCount,
    );

    if (state.settings.mode == ReminderMode.auto) {
      if (state.settings.autoCount == clamped) return;
      await _applyAndSync(state.settings.copyWith(autoCount: clamped));
      return;
    }

    final resized = ReminderScheduleHelper.resizeManualTimes(
      state.settings.manualTimes,
      clamped,
    );
    await _applyAndSync(state.settings.copyWith(manualTimes: resized));
  }

  Future<void> updateManualTime(int index, ReminderTime newTime) async {
    final updated = ReminderScheduleHelper.updateManualTimeAt(
      state.settings.manualTimes,
      index,
      newTime,
    );
    if (updated == null) {
      emit(
        state.copyWith(
          infoMessage: currentAppLocalizations().reminderDuplicateTimeInfo,
        ),
      );
      return;
    }

    await _applyAndSync(state.settings.copyWith(manualTimes: updated));
  }

  Future<void> setPauseMode(ReminderPauseMode pauseMode) async {
    if (state.settings.pauseMode == pauseMode) return;
    await _applyAndSync(state.settings.copyWith(pauseMode: pauseMode));
  }

  void clearMessage() {
    if (state.infoMessage != null) {
      emit(state.copyWith(clearMessage: true));
    }
  }

  Future<void> _applyAndSync(ReminderSettings next) async {
    await _userStorage.saveReminderSettings(next);
    await _syncSchedule(next);
    if (!isClosed) {
      emit(state.copyWith(settings: next, clearMessage: true));
    }
  }
}
