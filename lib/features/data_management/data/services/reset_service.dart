import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/notification_service.dart';
import 'package:money_flow/features/data_management/data/models/backup_type.dart';
import 'package:money_flow/features/security/data/services/app_lock_settings_service.dart';
import 'package:money_flow/features/security/data/services/pin_service.dart';

class ResetService {
  const ResetService({
    this.pinService,
    this.appLockSettingsService,
  });

  final PinService? pinService;
  final AppLockSettingsService? appLockSettingsService;

  int getCountForType(BackupType type) => type.count;

  int getTotalCountForTypes(Set<BackupType> types) {
    int total = 0;
    for (final type in types) {
      total += getCountForType(type);
    }
    return total;
  }

  Future<void> resetData(Set<BackupType> selectedTypes) async {
    if (selectedTypes.isEmpty) {
      throw Exception(currentAppLocalizations().dmNoItemsForResetError);
    }

    if (selectedTypes.contains(BackupType.transactions)) {
      await HiveService.instance.reset();
    }

    if (selectedTypes.contains(BackupType.categories)) {
      await HiveService.instance.clearCategories();
    }

    if (selectedTypes.contains(BackupType.pinnedCategories)) {
      await HiveService.instance.pinnedCategoriesStorage.clearAll();
    }

    if (selectedTypes.contains(BackupType.budgets)) {
      await HiveService.instance.clearBudgets();
    }

    if (selectedTypes.contains(BackupType.recurringTransactions)) {
      await HiveService.instance.clearRecurringTransactions();
    }

    if (selectedTypes.contains(BackupType.environments)) {
      await HiveService.instance.clearEnvironments();
    }

    if (selectedTypes.contains(BackupType.userProfile)) {
      await _resetProfileAndSettings();
    }
  }

  Future<void> _resetProfileAndSettings() async {
    final userStorage = HiveService.instance.userStorage;
    await HiveService.deleteUserModel();
    await userStorage.setBalanceHidden(false);
    await userStorage.setAutoShowKeyboardEnabled(true);
    await userStorage.resetThemePrimaryColor();
    await userStorage.resetThemeStyle();
    await userStorage.resetHomeWidgetSettings();
    await userStorage.resetReminderSettings();
    await userStorage.resetAppLanguage();
    await HiveService.instance.pinnedCategoriesStorage.clearAll();

    try {
      await NotificationService.instance.cancelAllReminders();
    } catch (_) {
      // Ignore if notification plugin is unavailable (e.g. unit tests).
    }

    await (appLockSettingsService ?? AppLockSettingsService()).reset();
    try {
      await (pinService ?? PinService()).clearPin();
    } catch (_) {
      // Ignore if secure storage channel is unavailable (e.g. unit tests).
    }
  }
}
