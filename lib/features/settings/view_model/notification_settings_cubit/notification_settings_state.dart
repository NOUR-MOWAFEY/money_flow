import 'package:money_flow/features/settings/data/models/reminder_settings.dart';

class NotificationSettingsState {
  const NotificationSettingsState({
    required this.settings,
    this.infoMessage,
  });

  final ReminderSettings settings;
  final String? infoMessage;

  NotificationSettingsState copyWith({
    ReminderSettings? settings,
    String? infoMessage,
    bool clearMessage = false,
  }) {
    return NotificationSettingsState(
      settings: settings ?? this.settings,
      infoMessage: clearMessage ? null : (infoMessage ?? this.infoMessage),
    );
  }
}
